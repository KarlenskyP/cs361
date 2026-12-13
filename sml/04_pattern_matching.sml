(* Topic 04: pattern matching.  *)

(* Slide 38: reverse by patterns *)
fun reverse_pat(nil) = nil
  | reverse_pat(x::xs) = reverse_pat(xs) @ [x];

(* Slide 39: factorial by patterns *)
fun fact(0) = 1
  | fact(n) = n*fact(n-1);

(* Slide 40: reverse1 works on ANY list *)
   
fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];
