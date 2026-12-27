let is_imm_operand = function Asm.Imm _ -> true | _ -> false
let is_mem_operand = function Asm.Stack _ | Asm.Data _ -> true | _ -> false
let is_reg_operand = function Asm.Reg _ -> true | _ -> false

let fits_int32 (n : int64) : bool =
  n >= Int64.of_int32 Int32.min_int && n <= Int64.of_int32 Int32.max_int

(** Truncate to the low 32 bits, sign-extend back to int64. This is what the
    assembler does, but it emits a warning. We can apply ourselves to avoid the
    warning. *)
let truncate_to_int32 (n : int64) : int64 = Int64.of_int32 (Int64.to_int32 n)

let binary_mem_mem_fix (op : Asm.binary_operator) (typ : Asm.assembly_type)
    (src : Asm.operand) (dst : Asm.operand) : Asm.instruction list =
  [ Mov { typ; src; dst = Reg R10 }; Binary { op; typ; src = Reg R10; dst } ]

(** [fixup_instruction i] rewrites the instruction [i] if it is invalid in
    x86-64, such as a move from one stack location to another. In such cases, it
    inserts an intermediate move through a temporary register. All other
    instructions are returned unchanged. *)
let fixup_instruction (i : Asm.instruction) : Asm.instruction list =
  match i with
  (* SSE rewrites. These must stay above the general-purpose rules, which can
     otherwise match on Double. XMM14 used for src fixes and XMM15 for dst. *)
  (* movsd cannot use memory addresses as both source and destination *)
  | Mov { typ = Double; src; dst } when is_mem_operand src && is_mem_operand dst
    ->
      [
        Mov { typ = Double; src; dst = Reg XMM14 };
        Mov { typ = Double; src = Reg XMM14; dst };
      ]
  (* comisd second operand must be a register *)
  | Cmp { typ = Double; src; dst } when not (is_reg_operand dst) ->
      [
        Mov { typ = Double; src = dst; dst = Reg XMM15 };
        Cmp { typ = Double; src; dst = Reg XMM15 };
      ]
  (* addsd, subsd, mulsd, divsd, xorpd destination must be a register *)
  | Binary { op; typ = Double; src; dst } when not (is_reg_operand dst) ->
      [
        Mov { typ = Double; src = dst; dst = Reg XMM15 };
        Binary { op; typ = Double; src; dst = Reg XMM15 };
        Mov { typ = Double; src = Reg XMM15; dst };
      ]
  (* cvttsd2si destination must be a register *)
  | Cvttsd2si { dst_typ; src; dst } when not (is_reg_operand dst) ->
      [
        Cvttsd2si { dst_typ; src; dst = Reg R11 };
        Mov { typ = dst_typ; src = Reg R11; dst };
      ]
  (* cvtsi2sd source cannot be a constant and destination must be a register *)
  | Cvtsi2sd { src_typ; src; dst }
    when is_imm_operand src || not (is_reg_operand dst) ->
      let src_ins, src =
        if is_imm_operand src then
          ([ Asm.Mov { typ = src_typ; src; dst = Reg R10 } ], Asm.Reg R10)
        else ([], src)
      in

      if is_reg_operand dst then src_ins @ [ Cvtsi2sd { src_typ; src; dst } ]
      else
        src_ins
        @ [
            Cvtsi2sd { src_typ; src; dst = Reg XMM15 };
            Mov { typ = Double; src = Reg XMM15; dst };
          ]
  (* General-purpose register rewrites. R10 used for src fixes and R11 for dst. *)
  (* movq cannot move an out-of-range immediate directly into memory *)
  | Mov { typ = Quadword; src = Imm n; dst }
    when is_mem_operand dst && not (fits_int32 n) ->
      [
        Mov { typ = Quadword; src = Imm n; dst = Reg R10 };
        Mov { typ = Quadword; src = Reg R10; dst };
      ]
  (* movl truncates an oversized immediate to 32 bits with an assembler
     warning; truncate it ourselves to avoid the warning *)
  | Mov { typ = Longword; src = Imm n; dst } when not (fits_int32 n) ->
      [ Mov { typ = Longword; src = Imm (truncate_to_int32 n); dst } ]
  (* mov cannot use memory addresses as both source and destination *)
  | Mov { typ; src; dst } when is_mem_operand src && is_mem_operand dst ->
      [ Mov { typ; src; dst = Reg R10 }; Mov { typ; src = Reg R10; dst } ]
  (* movsx cannot use memory address as destination or constant as source *)
  | Movsx { src = Imm d; dst } when is_mem_operand dst ->
      [
        Mov { typ = Longword; src = Imm d; dst = Reg R10 };
        Movsx { src = Reg R10; dst = Reg R11 };
        Mov { typ = Quadword; src = Reg R11; dst };
      ]
  (* movsx cannot use memory addresses as a destination *)
  | Movsx { src; dst } when is_mem_operand dst ->
      [
        Movsx { src; dst = Reg R11 }; Mov { typ = Quadword; src = Reg R11; dst };
      ]
  (* movsx cannot use a constant value as a source *)
  | Movsx { src = Imm d; dst } ->
      [
        Mov { typ = Longword; src = Imm d; dst = Reg R10 };
        Movsx { src = Reg R10; dst };
      ]
  (* movzeroextend where destination is a register *)
  | MovZeroExtend { src; dst } when is_reg_operand dst ->
      [ Mov { typ = Longword; src; dst } ]
  (* movzeroextend where destination is in memory *)
  | MovZeroExtend { src; dst } when is_mem_operand dst ->
      [
        Mov { typ = Longword; src; dst = Reg R11 };
        Mov { typ = Quadword; src = Reg R11; dst };
      ]
  (* 1. cmpq cannot use an out-of-range immediate as its source; if dst is
        also a constant, stage both through registers *)
  | Cmp { typ = Quadword; src = Imm n; dst } when not (fits_int32 n) -> (
      let load_src = Asm.Mov { typ = Quadword; src = Imm n; dst = Reg R10 } in
      match dst with
      | Imm d ->
          [
            load_src;
            Mov { typ = Quadword; src = Imm d; dst = Reg R11 };
            Cmp { typ = Quadword; src = Reg R10; dst = Reg R11 };
          ]
      | _ -> [ load_src; Cmp { typ = Quadword; src = Reg R10; dst } ])
  (* 2. cmp cannot use memory addresses as both source and destination *)
  | Cmp { typ; src; dst } when is_mem_operand src && is_mem_operand dst ->
      [ Mov { typ; src; dst = Reg R10 }; Cmp { typ; src = Reg R10; dst } ]
  (* 3. cmp cannot use a constant as its destination, for any type *)
  | Cmp { typ; src = s; dst = Imm d } ->
      [
        Mov { typ; src = Imm d; dst = Reg R11 };
        Cmp { typ; src = s; dst = Reg R11 };
      ]
  (* imulq (quadword): src cannot be an out-of-range immediate, and dst
     cannot be memory or a constant *)
  | Binary { op = Mult; typ = Quadword; src = Imm n; dst }
    when not (fits_int32 n) -> (
      let load_src = Asm.Mov { typ = Quadword; src = Imm n; dst = Reg R10 } in
      match dst with
      | Stack _ | Data _ | Imm _ ->
          [
            load_src;
            Mov { typ = Quadword; src = dst; dst = Reg R11 };
            Binary { op = Mult; typ = Quadword; src = Reg R10; dst = Reg R11 };
            Mov { typ = Quadword; src = Reg R11; dst };
          ]
      | _ ->
          [ load_src; Binary { op = Mult; typ = Quadword; src = Reg R10; dst } ]
      )
  (* mul cannot have memory address or constant as destination *)
  | Binary { op = Mult; typ; src; dst } -> (
      match dst with
      | Stack _ | Data _ | Imm _ ->
          [
            Mov { typ; src = dst; dst = Reg R11 };
            Binary { op = Mult; typ; src; dst = Reg R11 };
            Mov { typ; src = Reg R11; dst };
          ]
      | _ -> [ i ])
  (* other binary ops that cannot use memory addresses as both src and dest *)
  | Binary { op; typ; src; dst } when is_mem_operand src && is_mem_operand dst
    ->
      binary_mem_mem_fix op typ src dst
  (* addq/subq/andq/orq/xorq (quadword) cannot use an out-of-range immediate
     as a source *)
  | Binary
      {
        op = (Add | Sub | BwAnd | BwOr | BwXor) as op;
        typ = Quadword;
        src = Imm n;
        dst;
      }
    when not (fits_int32 n) ->
      [
        Mov { typ = Quadword; src = Imm n; dst = Reg R10 };
        Binary { op; typ = Quadword; src = Reg R10; dst };
      ]
  (* idiv/div cannot operate on constant values *)
  | Idiv { typ; src = Imm c } ->
      [ Mov { typ; src = Imm c; dst = Reg R10 }; Idiv { typ; src = Reg R10 } ]
  | Div { typ; src = Imm c } ->
      [ Mov { typ; src = Imm c; dst = Reg R10 }; Div { typ; src = Reg R10 } ]
  | Push (Imm n) when not (fits_int32 n) ->
      [ Mov { typ = Quadword; src = Imm n; dst = Reg R10 }; Push (Reg R10) ]
  | _ -> [ i ]

(** [fixup_func f] rewrites any invalid instructions in the function [f] by
    applying [fixup_instruction] to each instruction. This may expand a single
    instruction into multiple valid ones. *)
let fixup_func (f : Asm.top_level) : Asm.top_level =
  match f with
  | Function fn ->
      let fixed_func_instrs =
        fn.instructions
        |> List.concat_map (fun instr -> fixup_instruction instr)
      in
      Function
        { name = fn.name; global = fn.global; instructions = fixed_func_instrs }
  | StaticConstant c -> StaticConstant c
  | StaticVariable v -> StaticVariable v

(** [fixup_prog p] rewrites the assembly program [p] by fixing up any invalid
    instructions in each function. *)
let apply (Asm.Program p) : Asm.prog =
  let fixed_funcs = List.map fixup_func p in
  Program fixed_funcs
