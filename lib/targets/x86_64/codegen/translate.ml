(** System V x86-64 ordered argument registers *)
let int_arg_registers = [ Asm.DI; Asm.SI; Asm.DX; Asm.CX; Asm.R8; Asm.R9 ]

let double_arg_registers =
  [
    Asm.XMM0;
    Asm.XMM1;
    Asm.XMM2;
    Asm.XMM3;
    Asm.XMM4;
    Asm.XMM5;
    Asm.XMM6;
    Asm.XMM7;
  ]

let max_int_reg_args = List.length int_arg_registers
let max_double_reg_args = List.length double_arg_registers

let get_assembly_type_of_ctype (t : Ctype.t) : Asm.assembly_type =
  match t with
  | Int -> Asm.Longword
  | Long -> Asm.Quadword
  | UInt -> Asm.Longword
  | ULong -> Asm.Quadword
  | Double -> Asm.Double
  | FunType _ -> failwith "internal error: no assembly type for function type"

let get_assembly_type (o : Ir.value) (te : Analysis.Tenv.t) : Asm.assembly_type
    =
  get_assembly_type_of_ctype (Ir.get_value_type o te)

let value_is_signed (o : Ir.value) (te : Analysis.Tenv.t) : bool =
  Ctype.is_integer_signed (Ir.get_value_type o te)

let get_assembly_alignment (t : Ctype.t) : int =
  match t with
  | Int -> 4
  | Long -> 8
  | UInt -> 4
  | ULong -> 8
  | Double -> 8
  | FunType _ ->
      failwith "internal error: no assembly alignment for function type"

let compile_val (o : Ir.value) (consts : Asm.Pool.t) : Asm.operand =
  match o with
  | Constant (ConstInt n) -> Imm (Int64.of_int32 n)
  | Constant (ConstLong n) -> Imm n
  | Constant (ConstUInt n) -> Imm (Int64.of_int32 n)
  | Constant (ConstULong n) -> Imm n
  | Constant (ConstDouble f) ->
      let const_label = Asm.Pool.declare_double consts ~alignment:8 f in
      Data const_label
  | Var i -> Pseudo i

let classify_parameters (args : Ir.value list) te =
  let ints, doubles, stack =
    List.fold_left
      (fun (ints, doubles, stack) v ->
        match get_assembly_type v te with
        | Asm.Double when List.length doubles < max_double_reg_args ->
            (ints, v :: doubles, stack)
        | Asm.Double -> (ints, doubles, v :: stack)
        | (Asm.Longword | Asm.Quadword) when List.length ints < max_int_reg_args
          ->
            (v :: ints, doubles, stack)
        | Asm.Longword | Asm.Quadword -> (ints, doubles, v :: stack))
      ([], [], []) args
  in
  (List.rev ints, List.rev doubles, List.rev stack)

let set_up_parameters (params : string list) te : Asm.instruction list =
  let param_operand = function
    | Ir.Var name -> Asm.Pseudo name
    | Ir.Constant _ -> failwith "internal error: constant used as parameter"
  in
  let int_params, double_params, stack_params =
    classify_parameters (List.map (fun p -> Ir.Var p) params) te
  in

  (* Copy parameters out of registers *)
  let copy_from_regs regs params =
    List.mapi
      (fun i v ->
        Asm.Mov
          {
            typ = get_assembly_type v te;
            src = Reg (List.nth regs i);
            dst = param_operand v;
          })
      params
  in

  (* Copy parameters out of callers stack frame *)
  let copy_from_stack =
    List.mapi
      (fun i v ->
        Asm.Mov
          {
            typ = get_assembly_type v te;
            src = Stack (16 + (8 * i));
            dst = param_operand v;
          })
      stack_params
  in

  copy_from_regs int_arg_registers int_params
  @ copy_from_regs double_arg_registers double_params
  @ copy_from_stack

let compile_unary_op (uop : Ir.unary_operator) : Asm.unary_operator =
  match uop with
  | BwNot -> BwNot
  | Negate -> Neg
  | _ -> failwith "Cannot compile IR unary operator to ASM unary"

let compile_binary_op (bop : Ir.binary_operator) : Asm.binary_operator =
  match bop with
  | Add -> Add
  | Subtract -> Sub
  | Multiply -> Mult
  | BwAnd -> BwAnd
  | BwXor -> BwXor
  | BwOr -> BwOr
  | _ -> failwith "Cannot compile IR binary operator to ASM binary"

let compile_cc (bop : Ir.binary_operator) (is_signed : bool) : Asm.cond_code =
  match bop with
  | Equal -> E
  | NotEqual -> NE
  | LessOrEqual -> if is_signed then LE else BE
  | GreaterOrEqual -> if is_signed then GE else AE
  | LessThan -> if is_signed then L else B
  | GreaterThan -> if is_signed then G else A
  | _ -> failwith "Cannot compile IR binary operator to ASM cond code"

(* For double comparisons, comisd sets ZF=PF=CF=1 for a NaN comparison, so must
   check parity flag after comparison in [set_double_eq] and [set_double_ne]. *)

(* [a == b]: ZF=1 and PF=0 *)
let set_double_eq (dst : Asm.operand) : Asm.instruction list =
  [
    Asm.Mov { typ = Asm.Longword; src = Imm 0L; dst };
    SetCC (E, dst);
    Asm.Mov { typ = Asm.Longword; src = Imm 0L; dst = Reg AX };
    SetCC (NP, Reg AX);
    Asm.Binary { op = BwAnd; typ = Asm.Longword; src = Reg AX; dst };
  ]

(* [a != b]: ZF=0 or PF=1 *)
let set_double_ne (dst : Asm.operand) : Asm.instruction list =
  [
    Asm.Mov { typ = Asm.Longword; src = Imm 0L; dst };
    SetCC (NE, dst);
    Asm.Mov { typ = Asm.Longword; src = Imm 0L; dst = Reg AX };
    SetCC (P, Reg AX);
    Asm.Binary { op = BwOr; typ = Asm.Longword; src = Reg AX; dst };
  ]

let compile_return src te consts =
  let asm_val = compile_val src consts in
  let ret_type = get_assembly_type src te in
  match ret_type with
  | Asm.Double ->
      [ Asm.Mov { typ = Asm.Double; src = asm_val; dst = Reg XMM0 }; Ret ]
  | Asm.Longword | Asm.Quadword ->
      [ Asm.Mov { typ = ret_type; src = asm_val; dst = Reg AX }; Ret ]

let compile_unary_int op src dst te consts : Asm.instruction list =
  let src_val = compile_val src consts in
  let dst_val = compile_val dst consts in
  let src_typ = get_assembly_type src te in
  let dst_typ = get_assembly_type dst te in
  match op with
  (* Logical Not operator *)
  | Ir.Not ->
      [
        Cmp { typ = src_typ; src = Imm 0L; dst = src_val };
        Mov { typ = dst_typ; src = Imm 0L; dst = dst_val };
        SetCC (E, dst_val);
      ]
  (* Other unary operators *)
  | _ ->
      [
        Mov { typ = src_typ; src = src_val; dst = dst_val };
        Unary { op = compile_unary_op op; typ = src_typ; dst = dst_val };
      ]

let compile_unary_double op src dst consts : Asm.instruction list =
  let src_val = compile_val src consts in
  let dst_val = compile_val dst consts in
  match op with
  | Ir.Negate ->
      (* Requires 16-byte alignment for use with xorpd instruction. *)
      let mask = Asm.Pool.declare_double consts ~alignment:16 (-0.0) in
      [
        Mov { typ = Asm.Double; src = src_val; dst = dst_val };
        Binary { op = BwXor; typ = Asm.Double; src = Data mask; dst = dst_val };
      ]
  | Ir.Not ->
      [
        Asm.Binary
          { op = BwXor; typ = Asm.Double; src = Reg XMM0; dst = Reg XMM0 };
        Asm.Cmp { typ = Asm.Double; src = src_val; dst = Reg XMM0 };
      ]
      @ set_double_eq dst_val
  | BwNot | PreIncrement | PreDecrement | PostIncrement | PostDecrement ->
      failwith "internal error: invalid unary operator for double operand"

let compile_binary_int (op : Ir.binary_operator) src1 src2 dst te consts :
    Asm.instruction list =
  let src1_val = compile_val src1 consts in
  let src2_val = compile_val src2 consts in
  let dst_val = compile_val dst consts in
  let src1_typ = get_assembly_type src1 te in
  let src2_typ = get_assembly_type src2 te in
  let dst_typ = get_assembly_type dst te in
  let signed_operands = value_is_signed src1 te in
  match op with
  (* Division *)
  | Divide ->
      if signed_operands then
        [
          Mov { typ = src1_typ; src = src1_val; dst = Reg AX };
          Cdq src1_typ;
          Idiv { typ = src1_typ; src = src2_val };
          Mov { typ = src1_typ; src = Reg AX; dst = dst_val };
        ]
      else
        [
          Mov { typ = src1_typ; src = src1_val; dst = Reg AX };
          Mov { typ = src1_typ; src = Imm 0L; dst = Reg DX };
          Div { typ = src1_typ; src = src2_val };
          Mov { typ = src1_typ; src = Reg AX; dst = dst_val };
        ]
  | Remainder ->
      if signed_operands then
        [
          Mov { typ = src1_typ; src = src1_val; dst = Reg AX };
          Cdq src1_typ;
          Idiv { typ = src1_typ; src = src2_val };
          Mov { typ = src1_typ; src = Reg DX; dst = dst_val };
        ]
      else
        [
          Mov { typ = src1_typ; src = src1_val; dst = Reg AX };
          Mov { typ = src1_typ; src = Imm 0L; dst = Reg DX };
          Div { typ = src1_typ; src = src2_val };
          Mov { typ = src1_typ; src = Reg DX; dst = dst_val };
        ]
  (* Relational operators *)
  | Equal | NotEqual | LessOrEqual | GreaterOrEqual | LessThan | GreaterThan ->
      [
        Cmp { typ = src1_typ; src = src2_val; dst = src1_val };
        Mov { typ = dst_typ; src = Imm 0L; dst = dst_val };
        SetCC (compile_cc op signed_operands, dst_val);
      ]
  (* Bitwise left and right shifts *)
  | BwLeftShift -> (
      match src2_val with
      (* special case: shift using an immediate operand *)
      | Imm _ ->
          [
            Mov { typ = src1_typ; src = src1_val; dst = dst_val };
            Shl { typ = src1_typ; src = src2_val; dst = dst_val };
          ]
      (* otherwise: shift using value in cl register *)
      | _ ->
          [
            Mov { typ = src1_typ; src = src1_val; dst = dst_val };
            Mov { typ = src2_typ; src = src2_val; dst = Reg CX };
            Shl { typ = src1_typ; src = Reg CX; dst = dst_val };
          ])
  | BwRightShift -> (
      let shift_ins typ src dst =
        if signed_operands then Asm.Sar { typ; src; dst }
        else Asm.Shr { typ; src; dst }
      in
      match src2_val with
      (* special case: shift using an immediate operand *)
      | Imm _ ->
          [
            Mov { typ = src1_typ; src = src1_val; dst = dst_val };
            shift_ins src1_typ src2_val dst_val;
          ]
      (* otherwise: shift using value in cl register *)
      | _ ->
          [
            Mov { typ = src1_typ; src = src1_val; dst = dst_val };
            Mov { typ = src2_typ; src = src2_val; dst = Reg CX };
            shift_ins src1_typ (Reg CX) dst_val;
          ])
  (* Everything else *)
  | Add | Subtract | Multiply | BwAnd | BwXor | BwOr ->
      let maybe_mov =
        if src1_val = dst_val then []
        else [ Asm.Mov { typ = src1_typ; src = src1_val; dst = dst_val } ]
      in
      maybe_mov
      @ [
          Binary
            {
              op = compile_binary_op op;
              typ = src1_typ;
              src = src2_val;
              dst = dst_val;
            };
        ]

let compile_binary_double (op : Ir.binary_operator) src1 src2 dst te consts :
    Asm.instruction list =
  let src1_val = compile_val src1 consts in
  let src2_val = compile_val src2 consts in
  let dst_val = compile_val dst consts in
  let arith asm_op =
    [
      Asm.Mov { typ = Asm.Double; src = src1_val; dst = dst_val };
      Asm.Binary
        { op = asm_op; typ = Asm.Double; src = src2_val; dst = dst_val };
    ]
  in
  match op with
  | Add -> arith Asm.Add
  | Subtract -> arith Asm.Sub
  | Multiply -> arith Asm.Mult
  | Divide -> arith Asm.DivDouble
  | Equal | NotEqual | LessOrEqual | GreaterOrEqual | LessThan | GreaterThan
    -> (
      let flags_of a b = Asm.Cmp { typ = Asm.Double; src = b; dst = a } in
      let set_if cc =
        [
          Asm.Mov
            { typ = get_assembly_type dst te; src = Imm 0L; dst = dst_val };
          Asm.SetCC (cc, dst_val);
        ]
      in
      match op with
      | Equal -> flags_of src1_val src2_val :: set_double_eq dst_val
      | NotEqual -> flags_of src1_val src2_val :: set_double_ne dst_val
      | LessThan -> flags_of src2_val src1_val :: set_if A
      | LessOrEqual -> flags_of src2_val src1_val :: set_if AE
      | GreaterThan -> flags_of src1_val src2_val :: set_if A
      | GreaterOrEqual -> flags_of src1_val src2_val :: set_if AE
      | _ -> failwith "internal error: not a relational operator")
  | Remainder | BwAnd | BwXor | BwOr | BwLeftShift | BwRightShift ->
      failwith "internal error: invalid binary operator for double operands"

let zero_compare cond te consts : Asm.instruction list =
  let v = compile_val cond consts in
  match get_assembly_type cond te with
  | Asm.Double ->
      [
        Binary { op = BwXor; typ = Asm.Double; src = Reg XMM0; dst = Reg XMM0 };
        Cmp { typ = Asm.Double; src = v; dst = Reg XMM0 };
      ]
  | typ -> [ Cmp { typ; src = Imm 0L; dst = v } ]

let compile_jump_if_zero condition target te consts labels :
    Asm.instruction list =
  let cmp = zero_compare condition te consts in
  match get_assembly_type condition te with
  | Asm.Double ->
      (* NaN sets ZF and PF; it is not zero, so don't jump if PF=1. *)
      let skip = Ir.Namespace.generate_label labels "jz.nan" in
      cmp @ [ Asm.JmpCC (P, skip); Asm.JmpCC (E, target); Asm.Label skip ]
  | Asm.Longword | Asm.Quadword -> cmp @ [ Asm.JmpCC (E, target) ]

let compile_jump_if_not_zero condition target te consts : Asm.instruction list =
  let cmp = zero_compare condition te consts in
  match get_assembly_type condition te with
  | Asm.Double ->
      (* NaN is non-zero, so jump on NE or on PF=1. *)
      cmp @ [ Asm.JmpCC (NE, target); Asm.JmpCC (P, target) ]
  | Asm.Longword | Asm.Quadword -> cmp @ [ Asm.JmpCC (NE, target) ]

let compile_double_to_int src dst te consts : Asm.instruction list =
  [
    Cvttsd2si
      {
        dst_typ = get_assembly_type dst te;
        src = compile_val src consts;
        dst = compile_val dst consts;
      };
  ]

let compile_int_to_double src dst te consts : Asm.instruction list =
  [
    Cvtsi2sd
      {
        src_typ = get_assembly_type src te;
        src = compile_val src consts;
        dst = compile_val dst consts;
      };
  ]

let compile_double_to_uint src dst te consts labels : Asm.instruction list =
  let src_val = compile_val src consts in
  let dst_val = compile_val dst consts in
  match get_assembly_type dst te with
  | Asm.Longword ->
      (* unsigned int: convert to 64-bit signed value, then keep low 32 bits. *)
      [
        Cvttsd2si { dst_typ = Asm.Quadword; src = src_val; dst = Reg AX };
        Mov { typ = Asm.Longword; src = Reg AX; dst = dst_val };
      ]
  | Asm.Quadword ->
      (* unsigned long: values >=2^63 are shifted into signed range first. *)
      let bound =
        Asm.Data (Asm.Pool.declare_double consts ~alignment:8 Ctype.two_pow_63)
      in
      let out_of_range = Ir.Namespace.generate_label labels "d2ul.oor" in
      let finish = Ir.Namespace.generate_label labels "d2ul.end" in
      [
        Cmp { typ = Asm.Double; src = bound; dst = src_val };
        JmpCC (AE, out_of_range);
        Cvttsd2si { dst_typ = Asm.Quadword; src = src_val; dst = dst_val };
        Jmp finish;
        Label out_of_range;
        Mov { typ = Asm.Double; src = src_val; dst = Reg XMM1 };
        Binary { op = Sub; typ = Asm.Double; src = bound; dst = Reg XMM1 };
        Cvttsd2si { dst_typ = Asm.Quadword; src = Reg XMM1; dst = dst_val };
        Mov { typ = Asm.Quadword; src = Imm Int64.min_int; dst = Reg AX };
        (* Int64.min_int has same bit pattern as 2^63, as assembler sees it. *)
        Binary { op = Add; typ = Asm.Quadword; src = Reg AX; dst = dst_val };
        Label finish;
      ]
  | Asm.Double ->
      failwith "internal error: DoubleToUInt with double destination"

let compile_uint_to_double src dst te consts labels : Asm.instruction list =
  let src_val = compile_val src consts in
  let dst_val = compile_val dst consts in
  match get_assembly_type src te with
  | Asm.Longword ->
      (* unsigned int: zero extend to 64 bits, then signed conversion exact. *)
      [
        MovZeroExtend { src = src_val; dst = Reg AX };
        Cvtsi2sd { src_typ = Asm.Quadword; src = Reg AX; dst = dst_val };
      ]
  | Asm.Quadword ->
      (* unsigned long: halve with round-to-odd, convert, then double. *)
      let out_of_range = Ir.Namespace.generate_label labels "ul2d.oor" in
      let finish = Ir.Namespace.generate_label labels "ul2d.end" in
      [
        Cmp { typ = Asm.Quadword; src = Imm 0L; dst = src_val };
        JmpCC (L, out_of_range);
        Cvtsi2sd { src_typ = Asm.Quadword; src = src_val; dst = dst_val };
        Jmp finish;
        Label out_of_range;
        Mov { typ = Asm.Quadword; src = src_val; dst = Reg AX };
        Mov { typ = Asm.Quadword; src = Reg AX; dst = Reg DX };
        Shr { typ = Asm.Quadword; src = Imm 1L; dst = Reg DX };
        Binary { op = BwAnd; typ = Asm.Quadword; src = Imm 1L; dst = Reg AX };
        Binary { op = BwOr; typ = Asm.Quadword; src = Reg AX; dst = Reg DX };
        Cvtsi2sd { src_typ = Asm.Quadword; src = Reg DX; dst = dst_val };
        Binary { op = Add; typ = Asm.Double; src = dst_val; dst = dst_val };
        Label finish;
      ]
  | Asm.Double -> failwith "internal error: UIntToDouble with double source"

let copy_args_to_regs (regs : Asm.reg list) (args : Ir.value list) te consts =
  List.mapi
    (fun i v ->
      Asm.Mov
        {
          typ = get_assembly_type v te;
          src = compile_val v consts;
          dst = Reg (List.nth regs i);
        })
    args

let pad_stack (args : Ir.value list) =
  (* Align stack to 16 byte boundaries by padding *)
  let odd_length = List.length args mod 2 = 1 in
  let stack_padding = if odd_length then 8L else 0L in
  if odd_length then
    [
      Asm.Binary
        {
          op = Asm.Sub;
          typ = Asm.Quadword;
          src = Asm.Imm stack_padding;
          dst = Asm.Reg SP;
        };
    ]
  else []

let is_reg_or_imm = function Asm.Reg _ | Asm.Imm _ -> true | _ -> false

(** [build_stack_pushes args te consts ] Generates the list of assembly
    instructions to push stack-passed arguments for a function call, following
    System V ABI.

    The incoming [stack_args] list is ordered left-to-right as written, but the
    System V ABI requires that the stack arguments be pushed right-to-left, i.e.
    the last stack argument is pushed first.

    For each argument:
    - If already a register or immediate or its type is Quadword, simply emit:
      push <arg>
    - Otherwise, ABI requires register push, so emit: mov <arg>, %ax push %ax

    - If the operand is already a register or immediate, or its assembly type is
      Quadword, emit directly: push <arg> (x86-64 [push] accepts a 64-bit
      register/memory operand or a sign-extended imm32, so a Quadword value in
      memory can be pushed as-is)
    - Otherwise (a Longword value sitting in memory), ABI requires that it must
      go through a register first: mov <arg>, %eax; push %rax *)
let build_stack_pushes (args : Ir.value list) te consts =
  let reversed = List.rev args in
  List.concat_map
    (fun a ->
      let asm_arg = compile_val a consts in
      let asm_typ = get_assembly_type a te in
      if is_reg_or_imm asm_arg || asm_typ = Asm.Quadword || asm_typ = Asm.Double
      then [ Asm.Push asm_arg ]
      else
        [
          Asm.Mov { typ = asm_typ; src = asm_arg; dst = Reg AX };
          Asm.Push (Reg AX);
        ])
    reversed

let deallocate_stack (args : Ir.value list) =
  let odd_length = List.length args mod 2 = 1 in
  let stack_padding = if odd_length then 8L else 0L in
  let bytes_to_remove =
    Int64.add (Int64.of_int (8 * List.length args)) stack_padding
  in
  if bytes_to_remove <> 0L then
    (* Deallocate stack *)
    [
      Asm.Binary
        {
          op = Asm.Add;
          typ = Asm.Quadword;
          src = Asm.Imm bytes_to_remove;
          dst = Asm.Reg SP;
        };
    ]
  else []

let function_return (dst : Ir.value) te consts =
  let asm_dst = compile_val dst consts in
  let ret_type = get_assembly_type dst te in
  match ret_type with
  | Asm.Double ->
      [ Asm.Mov { typ = Asm.Double; src = Reg XMM0; dst = asm_dst } ]
  | Asm.Longword | Asm.Quadword ->
      [ Asm.Mov { typ = ret_type; src = Reg AX; dst = asm_dst } ]

let compile_instruction (s : Ir.instruction) (te : Analysis.Tenv.t)
    (consts : Asm.Pool.t) (labels : Ir.Namespace.t) : Asm.instruction list =
  match s with
  | Return v -> compile_return v te consts
  | SignExtend { src; dst } ->
      [ Movsx { src = compile_val src consts; dst = compile_val dst consts } ]
  | Truncate { src; dst } ->
      [
        Mov
          {
            typ = Asm.Longword;
            src = compile_val src consts;
            dst = compile_val dst consts;
          };
      ]
  | ZeroExtend { src; dst } ->
      [
        MovZeroExtend
          { src = compile_val src consts; dst = compile_val dst consts };
      ]
  | DoubleToInt { src; dst } -> compile_double_to_int src dst te consts
  | DoubleToUInt { src; dst } -> compile_double_to_uint src dst te consts labels
  | IntToDouble { src; dst } -> compile_int_to_double src dst te consts
  | UIntToDouble { src; dst } -> compile_uint_to_double src dst te consts labels
  | Unary { op; src; dst } -> (
      match get_assembly_type src te with
      | Double -> compile_unary_double op src dst consts
      | Longword | Quadword -> compile_unary_int op src dst te consts)
  | Binary { op; src1; src2; dst } -> (
      match get_assembly_type src1 te with
      | Double -> compile_binary_double op src1 src2 dst te consts
      | Longword | Quadword -> compile_binary_int op src1 src2 dst te consts)
  | Jump { target } -> [ Jmp target ]
  | JumpIfZero { condition; target } ->
      compile_jump_if_zero condition target te consts labels
  | JumpIfNotZero { condition; target } ->
      compile_jump_if_not_zero condition target te consts
  | Copy { src; dst } ->
      [
        Mov
          {
            typ = get_assembly_type src te;
            src = compile_val src consts;
            dst = compile_val dst consts;
          };
      ]
  | Label i -> [ Label i ]
  | FunCall { fun_name; args; dst } ->
      (* Classify arguments *)
      let int_args, double_args, stack_args = classify_parameters args te in

      (* Adjust stack alignment *)
      let align_stack = pad_stack stack_args in

      (* Pass args in registers *)
      let copy_regs =
        copy_args_to_regs int_arg_registers int_args te consts
        @ copy_args_to_regs double_arg_registers double_args te consts
      in

      (* Pass args on stack *)
      let push_stack = build_stack_pushes stack_args te consts in

      (* Emit call instruction *)
      let emit_call = [ Asm.Call fun_name ] in

      (* Adjust stack pointer *)
      let pop_stack = deallocate_stack stack_args in

      (* Retrieve return value *)
      let ret_value = function_return dst te consts in

      (* Combine all instructions *)
      align_stack @ copy_regs @ push_stack @ emit_call @ pop_stack @ ret_value

let compile_func (f : Ir.top_level) (te : Analysis.Tenv.t) (consts : Asm.Pool.t)
    (labels : Ir.Namespace.t) : Asm.top_level =
  match f with
  | Function fn ->
      let args_ins = set_up_parameters fn.params te in
      let body_ins =
        List.map (fun i -> compile_instruction i te consts labels) fn.body
        |> List.flatten
      in
      let instructions = args_ins @ body_ins in
      (* let stack_size = 4 * List.length fn.params in *)
      Function { name = fn.name; global = fn.global; instructions }
  | StaticVariable { name; global; t; init } ->
      StaticVariable
        { name; global; alignment = get_assembly_alignment t; init }

let build_backend_symtab (te : Analysis.Tenv.t) (consts : Asm.Pool.t) : Symtab.t
    =
  let ae = Symtab.make () in
  (* Add entries from Type Environment. *)
  Hashtbl.iter
    (fun name (entry : Analysis.Tenv.type_entry) ->
      match entry.attrs with
      | FunAttr { defined; _ } -> Symtab.add_fun ae name defined
      | StaticAttr _ ->
          Symtab.add_obj ae name
            (get_assembly_type_of_ctype entry.c_type)
            true false
      | LocalAttr ->
          Symtab.add_obj ae name
            (get_assembly_type_of_ctype entry.c_type)
            false false)
    te.typed_idents;
  (* Add static constants from Pool. *)
  List.iter
    (fun (e : Asm.Pool.entry) ->
      let typ = get_assembly_type_of_ctype (Ctype.static_init_type e.init) in
      Symtab.add_obj ae e.name typ true true)
    (Asm.Pool.entries consts);
  ae

let apply (Program p : Ir.prog) (te : Analysis.Tenv.t) : Asm.prog * Symtab.t =
  let consts = Asm.Pool.make () in
  let labels = Ir.Namespace.make "asm" in
  let compiled_funcs = List.map (fun f -> compile_func f te consts labels) p in
  let compiled_consts = Asm.Pool.to_top_level consts in
  let compiled_prog = Asm.Program (compiled_funcs @ compiled_consts) in
  (compiled_prog, build_backend_symtab te consts)
