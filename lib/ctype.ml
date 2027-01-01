let uint_max = 0xFFFF_FFFFL
let two_pow_31 = ldexp 1.0 31 (* 2147483648.0 *)
let two_pow_32 = ldexp 1.0 32 (* 4294967296.0 *)
let two_pow_63 = ldexp 1.0 63 (* 9223372036854775808.0 *)
let two_pow_64 = ldexp 1.0 64 (* 18446744073709551616.0 *)

type t =
  | Int
  | Long
  | UInt
  | ULong
  | Double
  | FunType of { params : t list; ret : t }
  | Pointer of { referenced : t }
[@@deriving show, ord, eq]

type const =
  | ConstInt of int32
  | ConstLong of int64
  | ConstUInt of int32
  | ConstULong of int64
  | ConstDouble of float
[@@deriving show]

let const_integer_to_int64 = function
  | ConstInt i -> Int64.of_int32 i
  | ConstLong l -> l
  | ConstUInt i -> Int64.logand (Int64.of_int32 i) uint_max
  | ConstULong l -> l
  | ConstDouble _ ->
      failwith "internal error: can't extract int64 from ConstDouble"

let const_of_int64 t v =
  match t with
  | Int -> ConstInt (Int64.to_int32 v)
  | Long -> ConstLong v
  | UInt -> ConstUInt (Int64.to_int32 v)
  | ULong -> ConstULong v
  | Double -> ConstDouble (Int64.to_float v)
  | FunType _ -> failwith "internal error: constant with function type"
  | Pointer _ -> ConstULong v

let double_to_int (f : float) : int32 option =
  if Float.is_nan f then None
  else if f <= -.two_pow_31 -. 1.0 || f >= two_pow_31 then None
  else Some (Int32.of_float f)

let double_to_uint (f : float) : int32 option =
  if Float.is_nan f then None
  else if f <= -1.0 || f >= two_pow_32 then None
  else Some (Int64.to_int32 (Int64.of_float f))

let double_to_long (f : float) : int64 option =
  if Float.is_nan f then None
  else if f < -.two_pow_63 || f >= two_pow_63 then None
  else Some (Int64.of_float f)

let double_to_ulong (f : float) : int64 option =
  if Float.is_nan f then None
  else if f <= -1.0 || f >= two_pow_64 then None
  else if f < two_pow_63 then Some (Int64.of_float f)
  else
    let adjusted = f -. two_pow_63 in
    Some (Int64.logor (Int64.of_float adjusted) Int64.min_int)

let ulong_to_double (l : int64) : float =
  if Int64.compare l 0L >= 0 then Int64.to_float l
  else
    (* if top bit set, then halve, convert to float, then double *)
    let halved =
      Int64.logor (Int64.shift_right_logical l 1) (Int64.logand l 1L)
    in
    Int64.to_float halved *. 2.0

let const_convert_opt (target : t) (c : const) : const option =
  match (target, c) with
  | FunType _, _ ->
      failwith "internal error: cannot convert constant to function type"
  (* double-to-double *)
  | Double, ConstDouble f -> Some (ConstDouble f)
  (* integer-to-double *)
  | Double, ConstULong l -> Some (ConstDouble (ulong_to_double l))
  | Double, _ -> Some (ConstDouble (Int64.to_float (const_integer_to_int64 c)))
  (* double-to-integer *)
  | Int, ConstDouble f -> Option.map (fun i -> ConstInt i) (double_to_int f)
  | Long, ConstDouble f -> Option.map (fun i -> ConstLong i) (double_to_long f)
  | UInt, ConstDouble f -> Option.map (fun i -> ConstUInt i) (double_to_uint f)
  | ULong, ConstDouble f ->
      Option.map (fun i -> ConstULong i) (double_to_ulong f)
  (* integer-to-integer conversion *)
  | (Int | Long | UInt | ULong), _ ->
      Some (const_of_int64 target (const_integer_to_int64 c))
  | Pointer _, ConstDouble _ ->
      failwith "internal error: cannot convert double constant to pointer"
  | Pointer _, _ -> Some (ConstULong (const_integer_to_int64 c))

let const_convert (target : t) (c : const) : const =
  match const_convert_opt target c with
  | Some c' -> c'
  | None -> failwith "constant out of range for target type"

let const_one = function
  | Int -> ConstInt 1l
  | Long -> ConstLong 1L
  | UInt -> ConstUInt 1l
  | ULong -> ConstULong 1L
  | Double -> ConstDouble 1.0
  | FunType _ -> failwith "internal error: no unit constant for function type"
  | Pointer _ ->
      failwith "TODO: pointer increment support requires additional features"

type static_init =
  | IntInit of int32
  | LongInit of int64
  | UIntInit of int32
  | ULongInit of int64
  | DoubleInit of float
[@@deriving show]

let const_type = function
  | ConstInt _ -> Int
  | ConstLong _ -> Long
  | ConstUInt _ -> UInt
  | ConstULong _ -> ULong
  | ConstDouble _ -> Double

let static_init_type = function
  | IntInit _ -> Int
  | LongInit _ -> Long
  | UIntInit _ -> UInt
  | ULongInit _ -> ULong
  | DoubleInit _ -> Double

let zero_init = function
  | Int -> IntInit 0l
  | Long -> LongInit 0L
  | UInt -> UIntInit 0l
  | ULong -> ULongInit 0L
  | Double -> DoubleInit 0.0
  | Pointer _ -> ULongInit 0L
  | FunType _ ->
      failwith "internal error: function type has no static initialiser"

let is_integer_zero c = const_integer_to_int64 c = 0L

let is_zero = function
  | ConstDouble f -> f = 0.0
  | c -> const_integer_to_int64 c = 0L

let integer_size_bytes = function
  | Int -> 4
  | UInt -> 4
  | Long -> 8
  | ULong -> 8
  | Double -> failwith "internal error: double type has no integer size"
  | FunType _ -> failwith "internal error: function type has no integer size"
  | Pointer _ -> 8

let compare_integer_size t1 t2 =
  Int.compare (integer_size_bytes t1) (integer_size_bytes t2)

let integer_bit_width t = Int64.of_int (integer_size_bytes t * 8)

let is_integer_signed = function
  | Int -> true
  | UInt -> false
  | Long -> true
  | ULong -> false
  | Double -> failwith "internal error: double type has no sign"
  | FunType _ -> failwith "internal error: function type has no sign"
  | Pointer _ -> false

let compare_integer_const c1 c2 =
  match (c1, c2) with
  | ConstInt a, ConstInt b -> Int32.compare a b
  | ConstUInt a, ConstUInt b -> Int32.unsigned_compare a b
  | ConstLong a, ConstLong b -> Int64.compare a b
  | ConstULong a, ConstULong b -> Int64.unsigned_compare a b
  | _ -> failwith "internal error: integer types must match for comparison"

let compare_const a b =
  match (a, b) with
  | ConstDouble x, ConstDouble y ->
      Int64.compare (Int64.bits_of_float x) (Int64.bits_of_float y)
  | _ -> Stdlib.compare a b

let is_arithmetic = function
  | Int | UInt | Long | ULong | Double -> true
  | FunType _ | Pointer _ -> false

let is_pointer = function
  | Int | UInt | Long | ULong | Double | FunType _ -> false
  | Pointer _ -> true
