(* Topic 04: pattern matching. Source: SML slides 37-40. *)

(* Slide 38: reverse by patterns (slide name: reverse) *)
fun reverse_pat(nil) = nil
  | reverse_pat(x::xs) = reverse_pat(xs) @ [x];

(* Slide 39: factorial by patterns *)
fun fact(0) = 1
  | fact(n) = n*fact(n-1);

(* Slide 40: reverse1 works on ANY list (even reals) because it only
   pattern-matches and never tests equality.
   FIX vs slide: the slide's reverse1 calls the equality-typed reverse,
   which would reintroduce the restriction. Here it calls itself. *)
fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];
