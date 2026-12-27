(** Common pretty printers for Ctype values. *)

let type_str (t : Charr.Ctype.t) =
  let rec go = function
    | Charr.Ctype.Int -> "int"
    | Charr.Ctype.Long -> "long"
    | Charr.Ctype.UInt -> "unsigned int"
    | Charr.Ctype.ULong -> "unsigned long"
    | Charr.Ctype.Double -> "double"
    | Charr.Ctype.FunType { params; ret } ->
        "(" ^ String.concat ", " (List.map go params) ^ ") -> " ^ go ret
  in
  go t

let type_str_opt = function None -> None | Some t -> Some (type_str t)

let double_str (f : float) : string =
  match Float.classify_float f with
  | FP_infinite -> if f > 0.0 then "inf" else "-inf"
  | FP_nan -> "nan"
  | FP_zero | FP_normal | FP_subnormal ->
      let round_trips p =
        let s = Printf.sprintf "%.*g" p f in
        if float_of_string s = f then Some s else None
      in
      let s =
        match List.find_map round_trips [ 15; 16 ] with
        | Some s -> s
        | None -> Printf.sprintf "%.17g" f
      in
      (* keep doubles visibly distinct from ints in the IR listing *)
      if String.contains s '.' || String.contains s 'e' then s else s ^ ".0"

let const_str (c : Charr.Ctype.const) =
  let int_str c = Int64.to_string (Charr.Ctype.const_integer_to_int64 c) in
  match c with
  | ConstInt _ -> int_str c
  | ConstLong _ -> int_str c ^ "L"
  | ConstUInt _ -> int_str c ^ "U"
  | ConstULong l -> Printf.sprintf "%LuUL" l
  | ConstDouble f -> double_str f

let static_init_str : Charr.Ctype.static_init -> string = function
  | IntInit i -> Int32.to_string i
  | LongInit l -> Int64.to_string l ^ "L"
  | UIntInit i -> Printf.sprintf "%luU" i
  | ULongInit l -> Printf.sprintf "%LuUL" l
  | DoubleInit f -> double_str f
