(* Topic 05: higher-order, curried and partially applied functions.
   Source: SML slides 41-44. *)

fun double(x) = 2*x;   (* repeated from topic 01 so this file stands alone *)

fun square(x) = (x:int)*x;

(* Slide 41: apply f to every element (the slides' version of map) *)
fun apply(f,L) =
  if (L=[]) then []
  else f(hd(L))::(apply(f,tl(L)));

(* Slide 43: exp tupled and curried.
   FIX vs slide: the slide writes  exp1 x y-1  which SML parses as
   (exp1 x y) - 1 and never terminates. It must be  exp1 x (y-1). *)
fun exp(x,0) = 1
  | exp(x,y) = x * exp(x,y-1);

fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);

(* Slide 44: partially instantiated functions *)
val powersOf3  = exp1 3;
val powersOf10 = exp1 10;
