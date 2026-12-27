type section = Text | Rodata | Data | Bss
type operand_width = Byte | Long | Quad | Xmm

let emit_cc (o : Asm.cond_code) : string =
  match o with
  | E -> "e"
  | NE -> "ne"
  | G -> "g"
  | GE -> "ge"
  | L -> "l"
  | LE -> "le"
  | A -> "a"
  | AE -> "ae"
  | B -> "b"
  | BE -> "be"
  | P -> "p"
  | NP -> "np"

let width_of_asm_type : Asm.assembly_type -> operand_width = function
  | Longword -> Long
  | Quadword -> Quad
  | Double -> Xmm

let suffix_of_asm_type : Asm.assembly_type -> string = function
  | Longword -> "l"
  | Quadword -> "q"
  | Double -> "sd"

let reg_name (s : operand_width) (r : Asm.reg) : string =
  match (s, r) with
  | Byte, AX -> "%al"
  | Long, AX -> "%eax"
  | Quad, AX -> "%rax"
  | Byte, CX -> "%cl"
  | Long, CX -> "%ecx"
  | Quad, CX -> "%rcx"
  | Byte, DX -> "%dl"
  | Long, DX -> "%edx"
  | Quad, DX -> "%rdx"
  | Byte, DI -> "%dil"
  | Long, DI -> "%edi"
  | Quad, DI -> "%rdi"
  | Byte, SI -> "%sil"
  | Long, SI -> "%esi"
  | Quad, SI -> "%rsi"
  | Byte, R8 -> "%r8b"
  | Long, R8 -> "%r8d"
  | Quad, R8 -> "%r8"
  | Byte, R9 -> "%r9b"
  | Long, R9 -> "%r9d"
  | Quad, R9 -> "%r9"
  | Byte, R10 -> "%r10b"
  | Long, R10 -> "%r10d"
  | Quad, R10 -> "%r10"
  | Byte, R11 -> "%r11b"
  | Long, R11 -> "%r11d"
  | Quad, R11 -> "%r11"
  | Xmm, XMM0 -> "%xmm0"
  | Xmm, XMM1 -> "%xmm1"
  | Xmm, XMM2 -> "%xmm2"
  | Xmm, XMM3 -> "%xmm3"
  | Xmm, XMM4 -> "%xmm4"
  | Xmm, XMM5 -> "%xmm5"
  | Xmm, XMM6 -> "%xmm6"
  | Xmm, XMM7 -> "%xmm7"
  | Xmm, XMM8 -> "%xmm8"
  | Xmm, XMM9 -> "%xmm9"
  | Xmm, XMM10 -> "%xmm10"
  | Xmm, XMM11 -> "%xmm11"
  | Xmm, XMM12 -> "%xmm12"
  | Xmm, XMM13 -> "%xmm13"
  | Xmm, XMM14 -> "%xmm14"
  | Xmm, XMM15 -> "%xmm15"
  | _, SP -> "%rsp"
  | _ -> failwith "internal error: register does not match operand width"

let data_label (name : string) (a_env : Symtab.t) : string =
  if Symtab.is_constant a_env name then ".L" ^ name else name

let emit_op (s : operand_width) (o : Asm.operand) (a_env : Symtab.t) : string =
  match o with
  | Reg r -> reg_name s r
  | Stack i -> Printf.sprintf "%d(%%rbp)" i
  | Imm i -> Printf.sprintf "$%Ld" i
  | Data name -> Printf.sprintf "%s(%%rip)" (data_label name a_env)
  | Pseudo s ->
      failwith
        (Printf.sprintf
           "internal error: pseudo-register '%s' not lowered before emission" s)

let format_instruction (i : string) (o : string) : string =
  let ins = Printf.sprintf "    %s" i in
  Printf.sprintf "%-16s%s" ins o

let format_bare_instruction (i : string) : string = Printf.sprintf "    %s" i
let format_label (l : string) : string = Printf.sprintf ".L%s:" l
let format_function (f : string) : string = Printf.sprintf "%s:" f

let static_init_comment : Ctype.static_init -> string option = function
  | DoubleInit f -> Some (Printf.sprintf "%.17g" f)
  | _ -> None

let format_directive (directive : string) (value : string)
    (comment : string option) : string =
  let line = format_instruction directive value in
  match comment with None -> line | Some c -> Printf.sprintf "%s # %s" line c

(** Emit a two-operand instruction, each operand printed at its own size *)
let emit_two_operand (mnemonic : string) (src_size : operand_width)
    (dst_size : operand_width) (src : Asm.operand) (dst : Asm.operand)
    (a_env : Symtab.t) : string =
  let ops =
    Printf.sprintf "%s, %s"
      (emit_op src_size src a_env)
      (emit_op dst_size dst a_env)
  in
  format_instruction mnemonic ops

(** common case: both operands share [typ]'s width *)
let emit_typed_binop (mnemonic_base : string) (typ : Asm.assembly_type)
    (src : Asm.operand) (dst : Asm.operand) (a_env : Symtab.t) : string =
  let width = width_of_asm_type typ in
  emit_two_operand
    (mnemonic_base ^ suffix_of_asm_type typ)
    width width src dst a_env

let emit_typed_unop (mnemonic_base : string) (typ : Asm.assembly_type)
    (operand : Asm.operand) (a_env : Symtab.t) : string =
  format_instruction
    (mnemonic_base ^ suffix_of_asm_type typ)
    (emit_op (width_of_asm_type typ) operand a_env)

let emit_unary_op = function Asm.BwNot -> "not" | Asm.Neg -> "neg"

let emit_binary_op = function
  | Asm.Add -> "add"
  | Asm.Sub -> "sub"
  | Asm.Mult -> "imul"
  | Asm.DivDouble -> "div"
  | Asm.BwAnd -> "and"
  | Asm.BwXor -> "xor"
  | Asm.BwOr -> "or"

let static_init_directive : Ctype.static_init -> string * string = function
  | IntInit 0l | UIntInit 0l -> (".zero", "4")
  | LongInit 0L | ULongInit 0L -> (".zero", "8")
  | IntInit i -> (".long", Int32.to_string i)
  | UIntInit i -> (".long", Printf.sprintf "%lu" i)
  | LongInit i -> (".quad", Int64.to_string i)
  | ULongInit i -> (".quad", Printf.sprintf "%Lu" i)
  | DoubleInit f -> (".quad", Printf.sprintf "%Ld" (Int64.bits_of_float f))

let is_zero_init : Ctype.static_init -> bool = function
  | IntInit 0l | UIntInit 0l | LongInit 0L | ULongInit 0L -> true
  | _ -> false

let emit_instruction (i : Asm.instruction) (a_env : Symtab.t) : string list =
  match i with
  | Mov { typ; src; dst } -> [ emit_typed_binop "mov" typ src dst a_env ]
  | Movsx { src; dst } -> [ emit_two_operand "movslq" Long Quad src dst a_env ]
  | MovZeroExtend _ ->
      failwith "internal error: MovZeroExtend instruction has not been fixed"
  | Ret ->
      [
        format_instruction "movq" "%rbp, %rsp";
        format_instruction "popq" "%rbp";
        format_bare_instruction "ret";
      ]
  | Unary { op; typ; dst } ->
      [ emit_typed_unop (emit_unary_op op) typ dst a_env ]
  | Binary { op = BwXor; typ = Double; src; dst } ->
      [ emit_two_operand "xorpd" Xmm Xmm src dst a_env ]
  | Binary { op = Mult; typ = Double; src; dst } ->
      [ emit_typed_binop "mul" Double src dst a_env ]
  | Binary { op; typ; src; dst } ->
      [ emit_typed_binop (emit_binary_op op) typ src dst a_env ]
  | Cmp { typ = Double; src; dst } ->
      [ emit_typed_binop "comi" Double src dst a_env ]
  | Cmp { typ; src; dst } -> [ emit_typed_binop "cmp" typ src dst a_env ]
  | Idiv { typ; src } -> [ emit_typed_unop "idiv" typ src a_env ]
  | Div { typ; src } -> [ emit_typed_unop "div" typ src a_env ]
  | Cdq typ ->
      let mnemonic =
        match typ with
        | Asm.Longword -> "cdq"
        | Asm.Quadword -> "cqo"
        | Asm.Double ->
            failwith "internal error: sign extension not valid for double"
      in
      [ format_bare_instruction mnemonic ]
  | Shl { typ; src; dst } ->
      let width = width_of_asm_type typ in
      [
        emit_two_operand
          ("shl" ^ suffix_of_asm_type typ)
          Byte width src dst a_env;
      ]
  | Sar { typ; src; dst } ->
      let width = width_of_asm_type typ in
      [
        emit_two_operand
          ("sar" ^ suffix_of_asm_type typ)
          Byte width src dst a_env;
      ]
  | Shr { typ; src; dst } ->
      let width = width_of_asm_type typ in
      [
        emit_two_operand
          ("shr" ^ suffix_of_asm_type typ)
          Byte width src dst a_env;
      ]
  | Jmp l -> [ format_instruction "jmp" (Printf.sprintf ".L%s" l) ]
  | JmpCC (c, l) ->
      [
        format_instruction
          (Printf.sprintf "j%s" (emit_cc c))
          (Printf.sprintf ".L%s" l);
      ]
  | SetCC (c, o) ->
      [
        format_instruction
          (Printf.sprintf "set%s" (emit_cc c))
          (emit_op Byte o a_env);
      ]
  | Label l -> [ format_label l ]
  | Push o -> [ format_instruction "pushq" (emit_op Quad o a_env) ]
  | Call l -> [ format_instruction "call" (l ^ "@PLT") ]
  | Cvttsd2si { dst_typ; src; dst } ->
      [
        emit_two_operand
          ("cvttsd2si" ^ suffix_of_asm_type dst_typ)
          Xmm
          (width_of_asm_type dst_typ)
          src dst a_env;
      ]
  | Cvtsi2sd { src_typ; src; dst } ->
      [
        emit_two_operand
          ("cvtsi2sd" ^ suffix_of_asm_type src_typ)
          (width_of_asm_type src_typ)
          Xmm src dst a_env;
      ]

let emit_top_level (f : Asm.top_level) (a_env : Symtab.t) : string list =
  match f with
  | Function { name; global; instructions; _ } ->
      let global_directive =
        if global then [ format_instruction ".globl" name ] else []
      in
      let prologue =
        [
          format_function name;
          format_instruction "pushq" "%rbp";
          format_instruction "movq" "%rsp, %rbp";
        ]
      in
      let ins =
        instructions
        |> List.concat_map (fun instr -> emit_instruction instr a_env)
      in
      global_directive @ prologue @ ins
  | StaticConstant { name; alignment; init } ->
      let directive, value = static_init_directive init in
      [
        format_instruction ".align" (string_of_int alignment);
        format_function (data_label name a_env);
        format_directive directive value (static_init_comment init);
      ]
  | StaticVariable { name; global; alignment; init } ->
      let global_directive =
        if global then [ format_instruction ".globl" name ] else []
      in
      let directive, value = static_init_directive init in
      global_directive
      @ [
          format_instruction ".align" (string_of_int alignment);
          format_function name;
          format_directive directive value (static_init_comment init);
        ]

let section_of_top_level : Asm.top_level -> section = function
  | Function _ -> Text
  | StaticConstant _ -> Rodata
  | StaticVariable { init; _ } -> if is_zero_init init then Bss else Data

let section_header : section -> string = function
  | Text -> format_instruction ".section" ".text"
  | Rodata -> format_instruction ".section" ".rodata"
  | Data -> format_instruction ".section" ".data"
  | Bss -> format_instruction ".section" ".bss"

let emit_sections (items : Asm.top_level list) (a_env : Symtab.t) : string list
    =
  let _, rev_lines =
    List.fold_left
      (fun (current, acc) item ->
        let section = section_of_top_level item in
        let header =
          if current = Some section then [] else [ section_header section ]
        in
        (Some section, List.rev_append (header @ emit_top_level item a_env) acc))
      (None, []) items
  in
  List.rev rev_lines

let apply (Asm.Program p) (a_env : Symtab.t) : string =
  let footer =
    [ format_instruction ".section" ".note.GNU-stack,\"\",@progbits" ]
  in
  String.concat "\n" (emit_sections p a_env @ footer) ^ "\n"
