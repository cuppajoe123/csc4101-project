type bop = 
  | Add
  | Add_f
  | Minus
  | Minus_f
  | Mult
  | Mult_f
  | Divide
  | Divide_f
  | Leq
  | Geq

(** [typ] represents the type of an expression. *)
type typ =
  | TInt
  | TFloat
  | TBool

type expr = 
| Var of string
| Int of int
| Bool of bool
| Binop of bop * expr * expr
| Float of float
| Let of string * typ * expr * expr
| If of expr * expr * expr
