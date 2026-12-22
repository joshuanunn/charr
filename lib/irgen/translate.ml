let identifier_to_string = function
  | Ast.Identifier s -> s
  | _ -> failwith "expected Identifier"

let make_tmp (ns : Ir.Namespace.t) (te : Analysis.Tenv.t) (t : Ctype.t) :
    Ir.value =
  let var_name = Ir.Namespace.generate_tmp ns in
  Analysis.Tenv.add te (Ast.Identifier var_name)
    { c_type = t; attrs = Analysis.Tenv.LocalAttr };
  Ir.Var var_name

let build_initialiser (name : Ast.ident) (rhs : Ast.expr) : Ast.expr =
  Ast.untyped_expr (Ast.Assignment (Ast.untyped_expr (Ast.Var name), rhs))

let update_op (u : Ast.unop) : Ir.binary_operator =
  match u with
  | PreIncrement -> Add
  | PreDecrement -> Subtract
  | PostIncrement -> Add
  | PostDecrement -> Subtract
  | _ -> failwith "cannot map AST unary update operator to IR binary operator"

let convert_unop (u : Ast.unop) : Ir.unary_operator =
  match u with
  | BwNot -> BwNot
  | Negate -> Negate
  | Not -> Not
  | PreIncrement -> PreIncrement
  | PreDecrement -> PreDecrement
  | PostIncrement -> PostIncrement
  | PostDecrement -> PostDecrement

let convert_binop (u : Ast.binop) : Ir.binary_operator =
  match u with
  | Add -> Add
  | Subtract -> Subtract
  | Multiply -> Multiply
  | Divide -> Divide
  | Remainder -> Remainder
  | BwLeftShift -> BwLeftShift
  | BwRightShift -> BwRightShift
  | BwAnd -> BwAnd
  | BwXor -> BwXor
  | BwOr -> BwOr
  | Equal -> Equal
  | NotEqual -> NotEqual
  | LessOrEqual -> LessOrEqual
  | GreaterOrEqual -> GreaterOrEqual
  | LessThan -> LessThan
  | GreaterThan -> GreaterThan
  | _ -> failwith "cannot compile AST binary operator to IR binary"

let cast_instruction (src_t : Ctype.t) (dst_t : Ctype.t) src dst :
    Ir.instruction =
  match (src_t, dst_t) with
  | (Ctype.Int | Ctype.Long), Ctype.Double -> Ir.IntToDouble { src; dst }
  | (Ctype.UInt | Ctype.ULong), Ctype.Double -> Ir.UIntToDouble { src; dst }
  | Ctype.Double, (Ctype.Int | Ctype.Long) -> Ir.DoubleToInt { src; dst }
  | Ctype.Double, (Ctype.UInt | Ctype.ULong) -> Ir.DoubleToUInt { src; dst }
  | ( (Ctype.Int | Ctype.Long | Ctype.UInt | Ctype.ULong),
      (Ctype.Int | Ctype.Long | Ctype.UInt | Ctype.ULong) ) ->
      let size_cmp = Ctype.compare_integer_size dst_t src_t in
      if size_cmp = 0 then Ir.Copy { src; dst }
      else if size_cmp < 0 then Ir.Truncate { src; dst }
      else if Ctype.is_integer_signed src_t then Ir.SignExtend { src; dst }
      else Ir.ZeroExtend { src; dst }
  | Ctype.Double, Ctype.Double ->
      failwith "internal error: no-op cast in cast_instruction"
  | Ctype.FunType _, _ | _, Ctype.FunType _ ->
      failwith "internal error: cast involving function type"

(** Collect all [case] and [default] labels inside a statement AST node. *)
let rec collect_cases (s : Ast.stmt) : (Ast.expr option * string) list =
  match s with
  | Case { value; body; id = Some (CaseLabel i) } ->
      let label_name = Printf.sprintf "swit.cs.%s" i in
      let subcases = collect_cases body in
      (Some value, label_name) :: subcases
  | Default { body; id = Some (SwitchLabel i) } ->
      let label_name = Printf.sprintf "swit.df.%s" i in
      let subcases = collect_cases body in
      (None, label_name) :: subcases
  | Compound (Ast.Block items) ->
      List.concat_map
        (function Ast.S s -> collect_cases s | Ast.D _ -> [])
        items
  | If { then_smt; else_smt; _ } -> (
      collect_cases then_smt
      @ match else_smt with Some e -> collect_cases e | None -> [])
  | While { body; _ } | DoWhile { body; _ } | For { body; _ } ->
      collect_cases body
  | Label (_, s) -> collect_cases s
  | _ -> []

let rec convert_expr (e : Ast.expr) (ns : Ir.Namespace.t) (te : Analysis.Tenv.t)
    : Ir.value * Ir.instruction list =
  match e.e with
  | Constant c -> (Constant c, [])
  (* Insert any AST Vars into IR Vars, as names are gaurunteed unique *)
  | Var id -> (
      match id with
      | Identifier v -> (Var v, [])
      | _ -> failwith "Var name must be Identifier")
  | Cast { target_type; exp } ->
      let result, result_instructions = convert_expr exp ns te in
      let inner_type = Ast.get_type exp in
      if Ctype.equal inner_type target_type then (result, result_instructions)
        (* no-op: exp is already of target_type *)
      else
        let dst = make_tmp ns te target_type in
        let cast_ins = cast_instruction inner_type target_type result dst in
        (dst, result_instructions @ [ cast_ins ])
  | Unary { op : Ast.unop; exp : Ast.expr } -> (
      let src, src_instructions = convert_expr exp ns te in
      match op with
      (* Pre-update unary ops: adjust variable and return updated value *)
      | PreIncrement | PreDecrement ->
          let ins_adjust_var =
            Ir.Binary
              {
                op = update_op op;
                src1 = src;
                src2 = Constant (Ctype.const_one (Ast.get_type exp));
                dst = src;
              }
          in
          (src, src_instructions @ [ ins_adjust_var ])
      (* Post-update unary ops: adjust variable and return original value *)
      | PostIncrement | PostDecrement ->
          let tmp = make_tmp ns te (Ast.get_type exp) in
          let ins_copy_tmp = Ir.Copy { src; dst = tmp } in
          let ins_adjust_var =
            Ir.Binary
              {
                op = update_op op;
                src1 = src;
                src2 = Constant (Ctype.const_one (Ast.get_type exp));
                dst = src;
              }
          in
          (tmp, src_instructions @ [ ins_copy_tmp; ins_adjust_var ])
      (* Everything else *)
      | _ ->
          let tmp = make_tmp ns te (Ast.get_type e) in
          let instruction = Ir.Unary { op = convert_unop op; src; dst = tmp } in
          (tmp, src_instructions @ [ instruction ]))
  | Binary { op = And; left : Ast.expr; right : Ast.expr } ->
      let lhs, lhs_ins = convert_expr left ns te in
      let rhs, rhs_ins = convert_expr right ns te in
      let dst = make_tmp ns te (Ast.get_type e) in
      let lbs = Ir.Namespace.generate_label ns "and.fl" in
      let lbe = Ir.Namespace.generate_label ns "and.en" in
      let jzl = Ir.JumpIfZero { condition = lhs; target = lbs } in
      let jzr = Ir.JumpIfZero { condition = rhs; target = lbs } in
      let c1 = Ir.Copy { src = Constant (ConstInt 1l); dst } in
      let je = Ir.Jump { target = lbe } in
      let c0 = Ir.Copy { src = Constant (ConstInt 0l); dst } in
      ( dst,
        lhs_ins @ [ jzl ] @ rhs_ins
        @ [ jzr; c1; je; Ir.Label lbs; c0; Ir.Label lbe ] )
  | Binary { op = Or; left : Ast.expr; right : Ast.expr } ->
      let lhs, lhs_ins = convert_expr left ns te in
      let rhs, rhs_ins = convert_expr right ns te in
      let dst = make_tmp ns te (Ast.get_type e) in
      let lbs = Ir.Namespace.generate_label ns "or.tr" in
      let lbe = Ir.Namespace.generate_label ns "or.en" in
      let jzl = Ir.JumpIfNotZero { condition = lhs; target = lbs } in
      let jzr = Ir.JumpIfNotZero { condition = rhs; target = lbs } in
      let c0 = Ir.Copy { src = Constant (ConstInt 0l); dst } in
      let je = Ir.Jump { target = lbe } in
      let c1 = Ir.Copy { src = Constant (ConstInt 1l); dst } in
      ( dst,
        lhs_ins @ [ jzl ] @ rhs_ins
        @ [ jzr; c0; je; Ir.Label lbs; c1; Ir.Label lbe ] )
  | Binary { op : Ast.binop; left : Ast.expr; right : Ast.expr } ->
      let op = convert_binop op in
      let src1, src1_instructions = convert_expr left ns te in
      let src2, src2_instructions = convert_expr right ns te in
      let dst = make_tmp ns te (Ast.get_type e) in
      let instruction = Ir.Binary { op; src1; src2; dst } in
      (dst, src1_instructions @ src2_instructions @ [ instruction ])
  | Assignment (lhs, rhs) ->
      let result, ins_eval_result = convert_expr rhs ns te in
      let var, _ = convert_expr lhs ns te in
      let ins_copy_result = Ir.Copy { src = result; dst = var } in
      (var, ins_eval_result @ [ ins_copy_result ])
  | Conditional { cond_exp; then_exp; else_exp } ->
      let result = make_tmp ns te (Ast.get_type e) in
      let cond, cond_ins = convert_expr cond_exp ns te in
      let l_end = Ir.Namespace.generate_label ns "cond.en" in
      let l_e2 = Ir.Namespace.generate_label ns "cond.el" in
      let jz_cond = Ir.JumpIfZero { condition = cond; target = l_e2 } in
      let v1, e1_ins = convert_expr then_exp ns te in
      let c1 = Ir.Copy { src = v1; dst = result } in
      let j_end = Ir.Jump { target = l_end } in
      let v2, e2_ins = convert_expr else_exp ns te in
      let c2 = Ir.Copy { src = v2; dst = result } in
      ( result,
        cond_ins @ [ jz_cond ] @ e1_ins
        @ [ c1; j_end; Ir.Label l_e2 ]
        @ e2_ins @ [ c2; Ir.Label l_end ] )
  | FunctionCall { name : Ast.ident; args : Ast.expr list } ->
      let fun_name = identifier_to_string name in
      let arg_vals, arg_ins =
        List.split (List.map (fun e -> convert_expr e ns te) args)
      in
      let arg_instructions = List.concat arg_ins in
      (* TODO: need to handle dst properly (e.g. void) *)
      let dst = make_tmp ns te (Ast.get_type e) in
      let instruction = Ir.FunCall { fun_name; args = arg_vals; dst } in
      (dst, arg_instructions @ [ instruction ])
  | Comma (left, right) ->
      (* Evaluate left, but discard value *)
      let _, src1_instructions = convert_expr left ns te in
      (* Evaluate right, and return value *)
      let src2, src2_instructions = convert_expr right ns te in
      (src2, src1_instructions @ src2_instructions)

let rec convert_stmt (s : Ast.stmt) (ns : Ir.Namespace.t) (te : Analysis.Tenv.t)
    : Ir.instruction list =
  match s with
  | Return v ->
      let value, instructions = convert_expr v ns te in
      instructions @ [ Return value ]
  | Expression v ->
      let _, instructions = convert_expr v ns te in
      instructions
  | If { cond_exp; then_smt; else_smt = None } ->
      let cond, cond_ins = convert_expr cond_exp ns te in
      let l_end = Ir.Namespace.generate_label ns "if.en" in
      let jz_cond = Ir.JumpIfZero { condition = cond; target = l_end } in
      let then_ins = convert_stmt then_smt ns te in
      cond_ins @ [ jz_cond ] @ then_ins @ [ Ir.Label l_end ]
  | If { cond_exp; then_smt; else_smt = Some s } ->
      let cond, cond_ins = convert_expr cond_exp ns te in
      let l_end = Ir.Namespace.generate_label ns "if.en" in
      let l_else = Ir.Namespace.generate_label ns "if.el" in
      let jz_cond = Ir.JumpIfZero { condition = cond; target = l_else } in
      let then_ins = convert_stmt then_smt ns te in
      let j_end = Ir.Jump { target = l_end } in
      let else_ins = convert_stmt s ns te in
      cond_ins @ [ jz_cond ] @ then_ins @ [ j_end; Ir.Label l_else ] @ else_ins
      @ [ Ir.Label l_end ]
  | Compound b ->
      let (Block items) = b in
      List.map
        (fun node ->
          match node with
          | Ast.S s -> convert_stmt s ns te
          | Ast.D d -> convert_dclr d ns te)
        items
      |> List.flatten
  | Break id -> (
      match id with
      | Some (LoopLabel i) -> [ Jump { target = "loop.br." ^ i } ]
      | Some (SwitchLabel i) -> [ Jump { target = "swit.br." ^ i } ]
      | _ -> failwith "break statement has missing label")
  | Continue id -> (
      match id with
      | Some (LoopLabel i) -> [ Jump { target = "loop.ct." ^ i } ]
      | _ -> failwith "continue statement has missing label")
  | While { cond; body; id } -> (
      match id with
      | Some (LoopLabel i) ->
          let l_continue = "loop.ct." ^ i in
          let l_break = "loop.br." ^ i in
          let cond, cond_ins = convert_expr cond ns te in
          let jz_cond = Ir.JumpIfZero { condition = cond; target = l_break } in
          let body_ins = convert_stmt body ns te in
          let j_continue = Ir.Jump { target = l_continue } in
          [ Ir.Label l_continue ] @ cond_ins @ [ jz_cond ] @ body_ins
          @ [ j_continue ] @ [ Ir.Label l_break ]
      | _ -> failwith "while statement has missing label")
  | DoWhile { body; cond; id } -> (
      match id with
      | Some (LoopLabel i) ->
          let l_start = "loop.st." ^ i in
          let body_ins = convert_stmt body ns te in
          let cond, cond_ins = convert_expr cond ns te in
          let jz_cond =
            Ir.JumpIfNotZero { condition = cond; target = l_start }
          in
          [ Ir.Label l_start ] @ body_ins
          @ [ Ir.Label ("loop.ct." ^ i) ]
          @ cond_ins @ [ jz_cond ]
          @ [ Ir.Label ("loop.br." ^ i) ]
      | _ -> failwith "dowhile statement has missing label")
  | For { init; cond; post; body; id } -> (
      match id with
      | Some (LoopLabel i) ->
          let l_break = "loop.br." ^ i in
          let init_ins = convert_for_init init ns te in
          let l_start = "loop.st." ^ i in
          let cond_ins = convert_for_cond cond l_break ns te in
          let body_ins = convert_stmt body ns te in
          let post_ins = convert_for_post post ns te in
          let j_start = Ir.Jump { target = l_start } in
          init_ins @ [ Ir.Label l_start ] @ cond_ins @ body_ins
          @ [ Ir.Label ("loop.ct." ^ i) ]
          @ post_ins @ [ j_start ] @ [ Ir.Label l_break ]
      | _ -> failwith "for statement has missing label")
  | Switch { cond; body; id } -> (
      match id with
      | Some (SwitchLabel i) ->
          let switch_break = "swit.br." ^ i in
          let cond_val, cond_ins = convert_expr cond ns te in

          (* Collect all linked case and default labels *)
          let cases = collect_cases body in

          let default_label =
            match List.find_opt (fun (v, _) -> v = None) cases with
            | Some (_, lbl) -> Some lbl
            | None -> None
          in
          let cases_only =
            List.filter_map
              (function Some v, lbl -> Some (v, lbl) | None, _ -> None)
              cases
          in

          let dispatch_ins =
            List.concat_map
              (fun ((v : Ast.expr), lbl) ->
                let tmp = make_tmp ns te Ctype.Int in
                [
                  Ir.Binary
                    {
                      op = Ir.Equal;
                      src1 = cond_val;
                      src2 =
                        (match v.e with
                        | Ast.Constant c -> Ir.Constant c
                        | _ ->
                            failwith
                              "internal error: switch case value must be a \
                               constant");
                      dst = tmp;
                    };
                  Ir.JumpIfNotZero { condition = tmp; target = lbl };
                ])
              cases_only
          in

          let jmp_default =
            match default_label with
            | Some lbl -> [ Ir.Jump { target = lbl } ]
            | None -> [ Ir.Jump { target = switch_break } ]
          in

          let body_ins = convert_stmt body ns te in

          cond_ins @ dispatch_ins @ jmp_default @ body_ins
          @ [ Ir.Label switch_break ]
      | _ -> failwith "case statement has missing label")
  | Case { body; id; _ } -> (
      match id with
      | Some (CaseLabel i) ->
          let l_case = Printf.sprintf "swit.cs.%s" i in
          let body_ins = convert_stmt body ns te in
          [ Ir.Label l_case ] @ body_ins
      | _ -> failwith "case statement has missing label")
  | Default { body; id } -> (
      match id with
      | Some (SwitchLabel i) ->
          let l_case = "swit.df." ^ i in
          let body_ins = convert_stmt body ns te in
          [ Ir.Label l_case ] @ body_ins
      | _ -> failwith "default statement has missing label")
  | Goto id -> (
      match id with
      | GotoLabel id -> [ Jump { target = id } ]
      | _ -> failwith "goto statement has missing label")
  | Label (id, next_stmt) -> (
      match id with
      | GotoLabel name -> [ Ir.Label name ] @ convert_stmt next_stmt ns te
      | _ -> failwith "label statement has missing label")
  | Null -> []

and convert_dclr (d : Ast.decl) (ns : Ir.Namespace.t) (te : Analysis.Tenv.t) :
    Ir.instruction list =
  match d with
  (* Function declarations without body are discarded *)
  | FunDecl _ -> []
  (* Don't generate instructions for statics as these are handled in Tenv.t *)
  | VarDecl { storage = Some Static; _ } -> []
  (* Don't generate instructions for externs *)
  | VarDecl { storage = Some Extern; _ } -> []
  (* No need to generate instructions for variable declaration *)
  | VarDecl { storage = _; init = None; _ } -> []
  (* Handle a declaration with initialiser as an assignment expression *)
  | VarDecl { storage = _; name; init = Some rhs; _ } ->
      let initialiser = build_initialiser name rhs in
      let _, instructions = convert_expr initialiser ns te in
      instructions

and convert_for_init (i : Ast.for_init) (ns : Ir.Namespace.t)
    (te : Analysis.Tenv.t) : Ir.instruction list =
  match i with
  (* No need to generate instructions for variable declaration *)
  | InclDecl { init = None; _ } -> []
  (* Handle a declaration with initialiser as an assignment expression *)
  | InclDecl { name; init = Some rhs; _ } ->
      let initialiser = build_initialiser name rhs in
      let _, instructions = convert_expr initialiser ns te in
      instructions
  | InitExp (Some e) ->
      let _, ins = convert_expr e ns te in
      ins
  | InitExp None -> []

and convert_for_cond (e : Ast.expr option) (exit_target : string)
    (ns : Ir.Namespace.t) (te : Analysis.Tenv.t) : Ir.instruction list =
  match e with
  | Some exp ->
      let cond, cond_ins = convert_expr exp ns te in
      let jz_cond = Ir.JumpIfZero { condition = cond; target = exit_target } in
      cond_ins @ [ jz_cond ]
  | None -> []

and convert_for_post (e : Ast.expr option) (ns : Ir.Namespace.t)
    (te : Analysis.Tenv.t) : Ir.instruction list =
  match e with
  | Some exp ->
      let _, ins = convert_expr exp ns te in
      ins
  | None -> []

and convert_func (f : Ast.fun_decl) (te : Analysis.Tenv.t) : Ir.top_level =
  match f.body with
  | None ->
      failwith
        ("convert_func called on function declaration: "
        ^ identifier_to_string f.name)
  | Some (Block items) ->
      let func_name = identifier_to_string f.name in
      (* A Namespace allows generation of unique variable names and labels *)
      let ns = Ir.Namespace.make func_name in
      let body =
        List.map
          (fun node ->
            match node with
            | Ast.S s -> convert_stmt s ns te
            | Ast.D d -> convert_dclr d ns te)
          items
        |> List.flatten
      in
      Debug.log (fun () ->
          Format.eprintf "=== Namespace for %s ===\n%s\n\n" func_name
            (Ir.Namespace.show ns));
      (* Append "return 0" to the function end, in case no return present. Note
         that C standard states that in such cases, the return value is
         undefined, so choose by convention to always return int type. *)
      let body_safe_return = body @ [ Return (Constant (ConstInt 0l)) ] in
      let global = Analysis.Tenv.fun_is_global te f.name in
      Function
        {
          name = func_name;
          global;
          params =
            List.map
              (fun name ->
                let param_name = identifier_to_string name in
                param_name)
              f.params;
          body = body_safe_return;
        }

let convert_symbols (te : Analysis.Tenv.t) : Ir.top_level list =
  Analysis.Tenv.static_vars te
  |> List.filter_map (fun (name, global, t, init) ->
      match init with
      | Analysis.Tenv.Initial init ->
          Some (Ir.StaticVariable { name; global; t; init })
      | Analysis.Tenv.Tentative ->
          let init =
            match t with
            | Ctype.Int -> Ctype.IntInit 0l
            | Ctype.Long -> Ctype.LongInit 0L
            | Ctype.UInt -> Ctype.UIntInit 0l
            | Ctype.ULong -> Ctype.ULongInit 0L
            | Ctype.Double -> Ctype.DoubleInit 0.0
            | Ctype.FunType _ ->
                failwith "internal error: static variable with function type"
          in
          Some (Ir.StaticVariable { name; global; t; init })
      | Analysis.Tenv.NoInitialiser -> None)

let apply (Program p : Ast.prog) (te : Analysis.Tenv.t) : Ir.prog =
  (* AST pass: convert top-level function definitions into IR functions *)
  let ir_funcs =
    List.filter_map
      (function
        | Ast.FunDecl f -> (
            match f.body with
            | Some _ -> Some (convert_func f te) (* process func definitions *)
            | None -> None (* ignore func declarations *))
        | Ast.VarDecl _ -> None) (* top-level vars handled by symbol table *)
      p
  in

  (* Symbol-table pass: emit static var definitions from the type environment *)
  let ir_statics = convert_symbols te in

  Program (ir_funcs @ ir_statics)
