(** Constant folding pass *)

let bool_const b = Some (Ctype.ConstInt (if b then 1l else 0l))

let fold_unop_int (op : Ir.unary_operator) (c : Ctype.const) :
    Ctype.const option =
  let n = Ctype.const_integer_to_int64 c in
  match op with
  | Negate -> Some (Ctype.const_of_int64 (Ctype.const_type c) (Int64.neg n))
  | BwNot -> Some (Ctype.const_of_int64 (Ctype.const_type c) (Int64.lognot n))
  | Not ->
      Some (Ctype.ConstInt (if n = 0L then 1l else 0l))
      (* Not always yields Int *)
  | PreIncrement | PreDecrement | PostIncrement | PostDecrement ->
      failwith "internal error: increment/decrement with constant operand"

let fold_unop_double (op : Ir.unary_operator) (f : float) : Ctype.const option =
  match op with
  | Negate -> Some (Ctype.ConstDouble (-.f))
  | Not ->
      Some (Ctype.ConstInt (if f = 0.0 then 1l else 0l))
      (* Not always yields Int *)
  | BwNot -> failwith "internal error: bitwise not with double operand"
  | PreIncrement | PreDecrement | PostIncrement | PostDecrement ->
      failwith "internal error: increment/decrement with constant operand"

let fold_binop_int (op : Ir.binary_operator) (c1 : Ctype.const)
    (c2 : Ctype.const) : Ctype.const option =
  let t = Ctype.const_type c1 in
  let n1, n2 =
    (Ctype.const_integer_to_int64 c1, Ctype.const_integer_to_int64 c2)
  in
  match op with
  | Equal -> bool_const (Ctype.compare_integer_const c1 c2 = 0)
  | NotEqual -> bool_const (Ctype.compare_integer_const c1 c2 <> 0)
  | LessOrEqual -> bool_const (Ctype.compare_integer_const c1 c2 <= 0)
  | GreaterOrEqual -> bool_const (Ctype.compare_integer_const c1 c2 >= 0)
  | LessThan -> bool_const (Ctype.compare_integer_const c1 c2 < 0)
  | GreaterThan -> bool_const (Ctype.compare_integer_const c1 c2 > 0)
  | Add -> Some (Ctype.const_of_int64 t (Int64.add n1 n2))
  | Subtract -> Some (Ctype.const_of_int64 t (Int64.sub n1 n2))
  | Multiply -> Some (Ctype.const_of_int64 t (Int64.mul n1 n2))
  | Divide | Remainder -> (
      if n2 = 0L then None
      else
        match t with
        (* handle special overflow cases *)
        | Ctype.Int when n1 = Int64.of_int32 Int32.min_int && n2 = -1L -> None
        | Ctype.Long when n1 = Int64.min_int && n2 = -1L -> None
        (* handle standard cases *)
        | Ctype.Int | Ctype.Long ->
            let fn = if op = Divide then Int64.div else Int64.rem in
            Some (Ctype.const_of_int64 t (fn n1 n2))
        | Ctype.UInt | Ctype.ULong ->
            let fn =
              if op = Divide then Int64.unsigned_div else Int64.unsigned_rem
            in
            Some (Ctype.const_of_int64 t (fn n1 n2))
        | Ctype.Double | Ctype.FunType _ ->
            failwith "internal error: invalid type for integer binop")
  | BwAnd -> Some (Ctype.const_of_int64 t (Int64.logand n1 n2))
  | BwXor -> Some (Ctype.const_of_int64 t (Int64.logxor n1 n2))
  | BwOr -> Some (Ctype.const_of_int64 t (Int64.logor n1 n2))
  | (BwLeftShift | BwRightShift) when n2 < 0L || n2 >= Ctype.integer_bit_width t
    ->
      None (* shifting by < 0 or >= bit-width is UB *)
  | BwLeftShift ->
      Some (Ctype.const_of_int64 t (Int64.shift_left n1 (Int64.to_int n2)))
  | BwRightShift ->
      let shift = Int64.to_int n2 in
      let result =
        if Ctype.is_integer_signed t then Int64.shift_right n1 shift
        else Int64.shift_right_logical n1 shift
      in
      Some (Ctype.const_of_int64 t result)

let fold_binop_double (op : Ir.binary_operator) (c1 : float) (c2 : float) :
    Ctype.const option =
  match op with
  | Equal -> bool_const (c1 = c2)
  | NotEqual -> bool_const (c1 <> c2)
  | LessOrEqual -> bool_const (c1 <= c2)
  | GreaterOrEqual -> bool_const (c1 >= c2)
  | LessThan -> bool_const (c1 < c2)
  | GreaterThan -> bool_const (c1 > c2)
  | Add -> Some (Ctype.ConstDouble (c1 +. c2))
  | Subtract -> Some (Ctype.ConstDouble (c1 -. c2))
  | Multiply -> Some (Ctype.ConstDouble (c1 *. c2))
  | Divide -> Some (Ctype.ConstDouble (c1 /. c2))
  | Remainder | BwAnd | BwXor | BwOr | BwLeftShift | BwRightShift ->
      failwith "internal error: invalid operator for double operands"

let fold_unop op c =
  match c with
  | Ctype.ConstInt _ | Ctype.ConstLong _ | Ctype.ConstUInt _
  | Ctype.ConstULong _ ->
      fold_unop_int op c
  | Ctype.ConstDouble f -> fold_unop_double op f

let fold_binop op c1 c2 =
  match (c1, c2) with
  | Ctype.ConstDouble a, Ctype.ConstDouble b -> fold_binop_double op a b
  | Ctype.ConstDouble _, _ | _, Ctype.ConstDouble _ ->
      failwith "internal error: mixed double and integer operands"
  | _ -> fold_binop_int op c1 c2

let apply (i : Ir.instruction) (te : Analysis.Tenv.t) : Ir.instruction option =
  match i with
  | Copy { src = Constant c; dst }
  | SignExtend { src = Constant c; dst }
  | Truncate { src = Constant c; dst }
  | ZeroExtend { src = Constant c; dst }
  | DoubleToInt { src = Constant c; dst }
  | DoubleToUInt { src = Constant c; dst }
  | IntToDouble { src = Constant c; dst }
  | UIntToDouble { src = Constant c; dst } -> (
      let dst_typ = Ir.get_value_type dst te in
      match Ctype.const_convert_opt dst_typ c with
      | Some v -> Some (Copy { src = Constant v; dst })
      | None -> Some i)
  | Unary { op; src = Constant c; dst } -> (
      match fold_unop op c with
      | Some v -> Some (Copy { src = Constant v; dst })
      | None -> Some i)
  | Binary { op; src1 = Constant c1; src2 = Constant c2; dst } -> (
      match fold_binop op c1 c2 with
      | Some v -> Some (Copy { src = Constant v; dst })
      | None -> Some i)
  | JumpIfZero { condition = Constant c; target } ->
      if Ctype.is_zero c then Some (Jump { target }) else None
  | JumpIfNotZero { condition = Constant c; target } ->
      if Ctype.is_zero c then None else Some (Jump { target })
  | ins -> Some ins
