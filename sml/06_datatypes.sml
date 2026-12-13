(* Topic 06: datatypes - natural numbers. Source: SML slides 45-47. *)
datatype Nat = Zero | Suc of Nat;

fun plus n Zero = n
  | plus n (Suc(p)) = Suc(plus n p);

fun times n Zero = Zero
  | times n (Suc(p)) = plus (times n p) n;

fun natint Zero = 0
  | natint (Suc(n)) = natint(n) + 1;

fun intnat 0 = Zero
  | intnat n = Suc(intnat(n-1));
