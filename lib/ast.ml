type storage_class = Static | Extern [@@deriving show]

type type_specifier = TSInt | TSLong | TSSigned | TSUnsigned | TSDouble
[@@deriving show]

type specifier = SpecType of type_specifier | SpecStorage of storage_class
[@@deriving show]

type ident =
  | Identifier of string
  | GotoLabel of string
  | LoopLabel of string
  | SwitchLabel of string
  | CaseLabel of string
[@@deriving show]

type unop =
  | Negate
  | Not
  | BwNot
  | PreIncrement
  | PreDecrement
  | PostIncrement
  | PostDecrement
[@@deriving show]

type binop =
  | Add
  | Subtract
  | Multiply
  | Divide
  | Remainder
  | And
  | Or
  | BwLeftShift
  | BwRightShift
  | BwAnd
  | BwXor
  | BwOr
  | Equal
  | NotEqual
  | LessOrEqual
  | GreaterOrEqual
  | LessThan
  | GreaterThan
[@@deriving show]

type expr = { e : expr_kind; typ : Ctype.t option }

and expr_kind =
  | Constant of Ctype.const
  | Var of ident
  | Cast of { target_type : Ctype.t; exp : expr }
  | Unary of { op : unop; exp : expr }
  | Binary of { op : binop; left : expr; right : expr }
  | Assignment of expr * expr
  | Conditional of { cond_exp : expr; then_exp : expr; else_exp : expr }
  | FunctionCall of { name : ident; args : expr list }
  | Comma of expr * expr
  | Dereference of expr
  | AddrOf of expr
[@@deriving show]

type stmt =
  | Return of expr
  | Expression of expr
  | If of { cond_exp : expr; then_smt : stmt; else_smt : stmt option }
  | Compound of block
  | Break of ident option
  | Continue of ident option
  | While of { cond : expr; body : stmt; id : ident option }
  | DoWhile of { body : stmt; cond : expr; id : ident option }
  | For of {
      init : for_init;
      cond : expr option;
      post : expr option;
      body : stmt;
      id : ident option;
    }
  | Switch of { cond : expr; body : stmt; id : ident option }
  | Case of { value : expr; body : stmt; id : ident option }
  | Default of { body : stmt; id : ident option }
  | Goto of ident
  | Label of ident * stmt
  | Null
[@@deriving show]

and declarator =
  | Ident of string
  | PointerDeclarator of declarator
  | FunDeclarator of { params : param_info list; dec : declarator }

and param_info = Param of Ctype.t * declarator

and abstract_declarator =
  | AbstractPointer of abstract_declarator
  | AbstractBase

and decl = FunDecl of fun_decl | VarDecl of var_decl [@@deriving show]
and for_init = InclDecl of var_decl | InitExp of expr option [@@deriving show]
and block_item = S of stmt | D of decl [@@deriving show]
and block = Block of block_item list [@@deriving show]

and fun_decl = {
  name : ident;
  params : ident list;
  body : block option;
  fun_type : Ctype.t;
  storage : storage_class option;
}
[@@deriving show]

and var_decl = {
  name : ident;
  init : expr option;
  var_type : Ctype.t;
  storage : storage_class option;
}
[@@deriving show]

type prog = Program of decl list [@@deriving show]

type decl_specs = { spec_type : Ctype.t; spec_storage : storage_class option }
[@@deriving show]

let typed_expr kind t = { e = kind; typ = Some t }
let untyped_expr e = { e; typ = None }
let set_type e t = { e with typ = Some t }

let get_type e =
  match e.typ with
  | Some t -> t
  | None -> failwith "Internal error: expression not typed"

let extract_type types =
  if types = [] then failwith "Invalid declaration: missing type specifier"
  else if List.mem TSDouble types then begin
    match types with
    | [ TSDouble ] -> Ctype.Double
    | _ ->
        failwith
          "Invalid type specifier: can't combine 'double' with other type \
           specifiers"
  end
  else begin
    let width =
      match
        List.filter
          (function TSInt | TSLong | TSDouble -> true | _ -> false)
          types
      with
      | [] | [ TSInt ] -> Ctype.Int
      | [ TSLong; TSInt ] | [ TSInt; TSLong ] | [ TSLong ] -> Ctype.Long
      | [ TSDouble ] -> Ctype.Double
      | _ -> failwith "Invalid type specifier: multiple type keywords"
    in
    let is_signed =
      match
        List.filter
          (function TSSigned | TSUnsigned -> true | _ -> false)
          types
      with
      | [] | [ TSSigned ] -> true
      | [ TSUnsigned ] -> false
      | _ -> failwith "Invalid type specifier: conflicting signed/unsigned"
    in
    match (width, is_signed) with
    | Ctype.Int, true -> Ctype.Int
    | Ctype.Int, false -> Ctype.UInt
    | Ctype.Long, true -> Ctype.Long
    | Ctype.Long, false -> Ctype.ULong
    | _ -> failwith "internal error: not able to determine type width"
  end

let extract_specifiers (sl : specifier list) : decl_specs =
  let types, storages =
    List.partition_map
      (function SpecType t -> Either.left t | SpecStorage s -> Either.right s)
      sl
  in

  let spec_storage =
    match storages with
    | [] -> None
    | [ s ] -> Some s
    | _ -> failwith "Invalid storage specifier"
  in
  { spec_type = extract_type types; spec_storage }

let rec process_declarator (concrete : declarator) (base : Ctype.t) :
    string * Ctype.t * string list =
  match concrete with
  | Ident name -> (name, base, [])
  | PointerDeclarator d ->
      let derived_type = Ctype.Pointer { referenced = base } in
      process_declarator d derived_type
  | FunDeclarator { params; dec = Ident name } ->
      let process_param (Param (p_base, p_declarator)) =
        let p_name, p_type, _ = process_declarator p_declarator p_base in
        (match p_type with
        | Ctype.FunType _ ->
            failwith "function pointers in parameters not supported"
        | _ -> ());
        (p_name, p_type)
      in
      let param_names, param_types =
        List.split (List.map process_param params)
      in
      let derived_type = Ctype.FunType { params = param_types; ret = base } in
      (name, derived_type, param_names)
  | FunDeclarator _ ->
      failwith "can't apply additional type derivations to function type"

let rec process_abstract_declarator (abstract : abstract_declarator)
    (base : Ctype.t) : Ctype.t =
  match abstract with
  | AbstractPointer p ->
      process_abstract_declarator p (Ctype.Pointer { referenced = base })
  | AbstractBase -> base

let is_lvalue (e : expr) : bool =
  match e.e with Var _ | Dereference _ -> true | _ -> false

(** Unsuffixed int literals: int if value fits else long. *)
let unsuffixed_int_const (i : int64) : expr =
  if Int64.compare i (Int64.of_int32 Int32.max_int) <= 0 then
    untyped_expr (Constant (Ctype.ConstInt (Int64.to_int32 i)))
  else untyped_expr (Constant (Ctype.ConstLong i))

(** u-suffixed int literals: unsigned int if value fits else unsigned long. *)
let unsuffixed_uint_const (i : int64) : expr =
  if Int64.unsigned_compare i Ctype.uint_max <= 0 then
    untyped_expr (Constant (Ctype.ConstUInt (Int64.to_int32 i)))
  else untyped_expr (Constant (Ctype.ConstULong i))

let suffixed_long_const (i : int64) : expr =
  untyped_expr (Constant (Ctype.ConstLong i))

let suffixed_ulong_const (i : int64) : expr =
  untyped_expr (Constant (Ctype.ConstULong i))

let literal_to_int64 l =
  match l.e with
  | Constant c -> Ctype.const_integer_to_int64 c
  | _ -> failwith "Expected constant"

let identifier_name = function
  | Identifier name -> name
  | _ -> failwith "expected Identifier"
