type reg =
  | AX
  | CX
  | DX
  | DI
  | SI
  | R8
  | R9
  | R10
  | R11
  | SP
  | XMM0
  | XMM1
  | XMM2
  | XMM3
  | XMM4
  | XMM5
  | XMM6
  | XMM7
  | XMM8
  | XMM9
  | XMM10
  | XMM11
  | XMM12
  | XMM13
  | XMM14
  | XMM15
[@@deriving show]

type cond_code = E | NE | G | GE | L | LE | A | AE | B | BE | P | NP
[@@deriving show]

type assembly_type = Longword | Quadword | Double [@@deriving show]

type operand =
  | Imm of int64
  | Reg of reg
  | Pseudo of string
  | Stack of int
  | Data of string
[@@deriving show]

type unary_operator = BwNot | Neg [@@deriving show]

type binary_operator = Add | Sub | Mult | DivDouble | BwAnd | BwXor | BwOr
[@@deriving show]

type instruction =
  | Mov of { typ : assembly_type; src : operand; dst : operand }
  | Movsx of { src : operand; dst : operand }
  | MovZeroExtend of { src : operand; dst : operand }
  | Unary of { op : unary_operator; typ : assembly_type; dst : operand }
  | Binary of {
      op : binary_operator;
      typ : assembly_type;
      src : operand;
      dst : operand;
    }
  | Cmp of { typ : assembly_type; src : operand; dst : operand }
  | Idiv of { typ : assembly_type; src : operand }
  | Div of { typ : assembly_type; src : operand }
  | Cdq of assembly_type
  | Shl of { typ : assembly_type; src : operand; dst : operand }
  | Sar of { typ : assembly_type; src : operand; dst : operand }
  | Shr of { typ : assembly_type; src : operand; dst : operand }
  | Jmp of string
  | JmpCC of cond_code * string
  | SetCC of cond_code * operand
  | Label of string
  | Push of operand
  | Call of string
  | Ret
  | Cvttsd2si of { dst_typ : assembly_type; src : operand; dst : operand }
  | Cvtsi2sd of { src_typ : assembly_type; src : operand; dst : operand }
[@@deriving show]

type top_level =
  | Function of {
      name : string;
      global : bool;
      instructions : instruction list;
    }
  | StaticConstant of {
      name : string;
      alignment : int;
      init : Ctype.static_init;
    }
  | StaticVariable of {
      name : string;
      global : bool;
      alignment : int;
      init : Ctype.static_init;
    }
[@@deriving show]

type prog = Program of top_level list [@@deriving show]

module Frame = struct
  (** Tracks stack offsets to assign concrete stack slots. *)

  type t = {
    mutable offset : int;  (** Current top-of-stack offset *)
    stack_offsets : (string, int) Hashtbl.t;
        (** Map from variable names to stack offsets *)
  }

  let pp fmt (f : t) =
    (* Convert and sort entries by offset *)
    let entries =
      Hashtbl.fold
        (fun name offset acc -> (offset, name) :: acc)
        f.stack_offsets []
      |> List.sort (fun (o1, _) (o2, _) -> compare o2 o1)
    in
    let max_name_len =
      List.fold_left (fun m (_, name) -> max m (String.length name)) 0 entries
    in
    Format.fprintf fmt "Frame.t {\n";
    Format.fprintf fmt "  offset = %d;\n" f.offset;
    Format.fprintf fmt "  stack slots = {\n";
    List.iter
      (fun (offset, name) ->
        Format.fprintf fmt "    %-*s -> %d,\n" max_name_len name offset)
      entries;
    Format.fprintf fmt "  }\n";
    Format.fprintf fmt "}"

  let make () = { offset = 0; stack_offsets = Hashtbl.create 16 }

  (** Look up the stack offset for a variable name. *)
  let get_offset_opt f name = Hashtbl.find_opt f.stack_offsets name

  (** Set the stack offset for a variable name, using create or replace. *)
  let set_offset f name offset =
    Hashtbl.replace f.stack_offsets name offset;
    f.offset <- offset
end

module Pool = struct
  (** Tracks pool of static constants. *)

  type entry = {
    index : int;  (** Track declaration order. *)
    name : string;
    alignment : int;
    init : Ctype.static_init;
  }

  type t = {
    mutable counter : int;  (** Counter for unique labeling. *)
    declared : (int64 * int, entry) Hashtbl.t;
        (** Keyed on (bit pattern, alignment) to distinguish 0.0 and -0.0. *)
  }

  let make () = { counter = 0; declared = Hashtbl.create 16 }

  (** Declare a double constant, reusing an identical existing one. *)
  let declare_double (c : t) ~(alignment : int) (f : float) : string =
    let key = (Int64.bits_of_float f, alignment) in
    match Hashtbl.find_opt c.declared key with
    | Some e -> e.name
    | None ->
        let index = c.counter in
        c.counter <- index + 1;
        let name = Printf.sprintf "const.double.%d" index in
        Hashtbl.add c.declared key
          { index; name; alignment; init = Ctype.DoubleInit f };
        name

  (** List of constants, in declaration order. *)
  let entries (c : t) : entry list =
    Hashtbl.fold (fun _ e acc -> e :: acc) c.declared []
    |> List.sort (fun a b -> Int.compare a.index b.index)

  (** Convert all declared constants to ordered top-level items. *)
  let to_top_level (c : t) : top_level list =
    entries c
    |> List.map (fun e ->
        StaticConstant { name = e.name; alignment = e.alignment; init = e.init })
end
