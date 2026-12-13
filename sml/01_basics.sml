(* Topic 01: expressions, values, simple types, functions, recursion, evaluation.
   Source: SML slides 7, 13-21.  Run order: this file has no dependencies. *)

(* Binding names to values (slide 16) *)
val three = 3;
val five = 3 + 2;

(* Defining functions (slides 17-18) *)
fun double(x) = 2*x;

fun max(x:int, y:int, z:int) =
  if ((x>y) andalso (x>z)) then x
  else (if (y>z) then y else z);

(* Recursive definitions (slide 19) *)
fun factorial(x) = if x=0 then 1 else x*factorial(x-1);

(* Greatest common divisor (slide 20) *)
fun gcd(m,n):int =
  if m=n then n
  else if m>n then gcd(m-n,n)
  else gcd(m,n-m);

(* Slide 7: f(x,y) = x^2 + y + 1.5 *)
fun f(x,y) = x*x+y+1.5;

(* Slide 21: SML is eager (call-by-value). The argument is evaluated
   even though constOne never uses it. *)
fun constOne(x) = 1;
