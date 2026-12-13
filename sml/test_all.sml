(* test_all.sml - every SML test in one file.
   Put this file in the same folder as 01_basics.sml ... 07_binary_trees.sml.
   Run from that folder:   sml test_all.sml < /dev/null *)
(* Tiny test harness: check / raises / near / summary. *)
val passed = ref 0;
val failed = ref 0;

fun section name = print ("\n=== " ^ name ^ " ===\n");

fun check name cond =
  if cond then (passed := !passed + 1; print ("  PASS  " ^ name ^ "\n"))
  else (failed := !failed + 1; print ("  FAIL  " ^ name ^ "\n"));

(* passes only if f () raises some exception *)
fun raises name f =
  check name ((ignore (f ()); false) handle _ => true);

fun near (a:real, b:real) = Real.abs (a-b) < 1.0E~9;

fun realListEq (a : real list, b : real list) = ListPair.allEq Real.== (a, b);

fun cross (xs, ys) =
  List.concat (List.map (fn x => List.map (fn y => (x,y)) ys) xs);

val samples = [[]:int list, [1], [1,2], [3,1,2], [5,5,5],
               [9,8,7,6,5,4,3,2,1,0], [1,2,3,4,5,6,7,8,9,10]];

(* insertion sort on ints (used to compare against tree traversals) *)
fun isort (l : int list) =
  let fun ins (y, []) = [y]
        | ins (y, z::zs) = if y <= z then y::z::zs else z::ins(y, zs)
  in List.foldl (fn (x, acc) => ins (x, acc)) [] l end;

fun summary () =
  (print ("\nTOTAL: " ^ Int.toString (!passed) ^ " passed, "
          ^ Int.toString (!failed) ^ " failed\n");
   OS.Process.exit (if !failed = 0 then OS.Process.success
                    else OS.Process.failure));

(* ---------- 01_basics ---------- *)
use "01_basics.sml";
section "01 basics: values, functions, recursion, evaluation";
check "3+2 = 5" (3+2 = 5);
check "val three + val five = 8" (three + five = 8);
check "sqrt 2.0 is about 1.41421356237" (near (Math.sqrt 2.0, 1.41421356237));
check "not(true) = false" (not(true) = false);
check "true andalso false = false" ((true andalso false) = false);
check "true orelse false = true" ((true orelse false) = true);
check "negative int literal ~12" (~12 + 12 = 0);
check "double(222) = 444" (double(222) = 444);
check "double(0) = 0" (double(0) = 0);
check "double(~5) = ~10" (double(~5) = ~10);
check "max(3,2,2) = 3" (max(3,2,2) = 3);
check "max(1,5,3) = 5" (max(1,5,3) = 5);
check "max(1,2,9) = 9" (max(1,2,9) = 9);
check "max(4,4,4) = 4" (max(4,4,4) = 4);
check "max agrees with Int.max on grid"
  (List.all (fn ((a,b),c) => max(a,b,c) = Int.max(a, Int.max(b,c)))
            (cross (cross ([~2,0,3],[~1,0,5]), [~3,0,4])));
check "factorial(0) = 1" (factorial(0) = 1);
check "factorial(5) = 120" (factorial(5) = 120);
check "factorial(10) = 3628800" (factorial(10) = 3628800);
check "factorial(20) = 2432902008176640000" (factorial(20) = 2432902008176640000);
check "gcd(12,30) = 6" (gcd(12,30) = 6);
check "gcd(1,20) = 1" (gcd(1,20) = 1);
check "gcd(126,2357) = 1" (gcd(126,2357) = 1);
check "gcd(125,56345) = 5" (gcd(125,56345) = 5);
check "gcd(n,n) = n" (gcd(7,7) = 7);
check "gcd symmetric, divides both (1..15 grid)"
  (List.all (fn (m,n) => gcd(m,n) = gcd(n,m)
                         andalso m mod gcd(m,n) = 0
                         andalso n mod gcd(m,n) = 0)
            (cross (List.tabulate (15, fn i => i+1),
                    List.tabulate (15, fn i => i+1))));
check "f(2.0,3.0) = 8.5" (Real.==(f(2.0,3.0), 8.5));
check "f(0.0,0.0) = 1.5" (Real.==(f(0.0,0.0), 1.5));
raises "eager evaluation: unused argument is still evaluated"
  (fn () => constOne (raise Fail "boom"));
check "constOne 5 = 1" (constOne 5 = 1);

(* ---------- 02_tuples ---------- *)
use "02_tuples.sml";
section "02 tuples";
check "#1 t1 = 1" (#1 t1 = 1);
check "#2 t1 = 2" (#2 t1 = 2);
check "#3 t1 = 3" (#3 t1 = 3);
check "#1 t2 = 4" (#1 t2 = 4);
check "#1 (#2 t2) = 5.0" (Real.==(#1 (#2 t2), 5.0));
check "#2 (#2 t2) = 6" (#2 (#2 t2) = 6);
check "#1 t3 = 7" (#1 t3 = 7);
check "#2 t3 = 8.0" (Real.==(#2 t3, 8.0));
check "#3 t3 = nine" (#3 t3 = "nine");
check "int tuples compare with =" ((1,2) = (1,2) andalso not ((1,2) = (2,3)));

(* ---------- 03_lists ---------- *)
use "03_lists.sml";
section "03 lists";
check "hd [1,2,3] = 1" (hd [1,2,3] = 1);
check "tl [1,2,3] = [2,3]" (tl [1,2,3] = [2,3]);
check "hd [[1,2],[3]] = [1,2]" (hd [[1,2],[3]] = [1,2]);
check "tl [[1,2],[3]] = [[3]]" (tl [[1,2],[3]] = [[3]]);
raises "hd [] raises" (fn () => hd ([]:int list));
raises "tl [] raises" (fn () => tl ([]:int list));
check "5::[] = [5]" (5::[] = [5]);
check "1::[2,3] = [1,2,3]" (1::[2,3] = [1,2,3]);
check "[1,2]::[[3],[4,5,6,7]]" ([1,2]::[[3],[4,5,6,7]] = [[1,2],[3],[4,5,6,7]]);
check "[1,2,3] = 1::[2,3]" ([1,2,3] = 1::[2,3]);
check "[1,2,3] = [1,2,3]" ([1,2,3] = [1,2,3]);
check "[1,2] = [2,1] is false" (not ([1,2] = [2,1]));
check "tl [1] = []" (tl [1] = []);
check "[1,2] <> [1,2,3]" ([1,2] <> [1,2,3]);
check "@ operator" ([1,2] @ [3] = [1,2,3]);

(* concat *)
check "concat([1,2],[3]) = [1,2,3]" (concat([1,2],[3]) = [1,2,3]);
check "concat([1,2],[3,4,5])" (concat([1,2],[3,4,5]) = [1,2,3,4,5]);
check "concat([],[1,2]) = [1,2]" (concat([],[1,2]) = [1,2]);
check "concat([1,2],[]) = [1,2]" (concat([1,2],[]) = [1,2]);
check "concat([],[]) = []" (concat([]:int list, []) = []);
check "concat agrees with @ on all sample pairs"
  (List.all (fn (a,b) => concat(a,b) = a @ b) (cross (samples, samples)));

(* length *)
check "length [1,2,3] = 3" (length [1,2,3] = 3);
check "length [[5],[4],[3],[2,1]] = 4" (length [[5],[4],[3],[2,1]] = 4);
check "length [] = 0" (length ([]:int list) = 0);
check "length(concat(a,b)) = length a + length b"
  (List.all (fn (a,b) => length (concat(a,b)) = length a + length b)
            (cross (samples, samples)));
check "length agrees with List.length"
  (List.all (fn l => length l = List.length l) samples);

(* doubleall *)
check "doubleall [1,3,5,7] = [2,6,10,14]" (doubleall [1,3,5,7] = [2,6,10,14]);
check "doubleall [] = []" (doubleall [] = []);
check "doubleall agrees with map"
  (List.all (fn l => doubleall l = map (fn x => 2*x) l) samples);

(* reverse_if *)
check "reverse_if [1,2,3] = [3,2,1]" (reverse_if [1,2,3] = [3,2,1]);
check "reverse_if nil = nil" (reverse_if ([]:int list) = []);
check "reverse_if (reverse_if l) = l"
  (List.all (fn l => reverse_if (reverse_if l) = l) samples);
check "reverse_if agrees with built-in rev"
  (List.all (fn l => reverse_if l = rev l) samples);
check "length (reverse_if l) = length l"
  (List.all (fn l => length (reverse_if l) = length l) samples);
(* Not testable at run time: [1.2] = [1.2] and reverse_if on reals are
   COMPILE errors (real is not an equality type) - see slide 36. *)

(* ---------- 04_pattern_matching ---------- *)
use "04_pattern_matching.sml";
section "04 pattern matching";
check "reverse_pat [1,2,3] = [3,2,1]" (reverse_pat [1,2,3] = [3,2,1]);
check "reverse_pat nil = nil" (reverse_pat ([]:int list) = []);
check "reverse_pat agrees with rev"
  (List.all (fn l => reverse_pat l = rev l) samples);
check "reverse_pat agrees with reverse_if"
  (List.all (fn l => reverse_pat l = reverse_if l) samples);
check "fact 0 = 1" (fact 0 = 1);
check "fact 5 = 120" (fact 5 = 120);
check "fact agrees with product 1..n for n = 0..12"
  (List.all (fn n => fact n = List.foldl (fn (a,b) => a*b) 1
                                         (List.tabulate (n, fn i => i+1)))
            (List.tabulate (13, fn i => i)));
check "reverse1 on ints" (reverse1 [1,2,3] = [3,2,1]);
check "reverse1 on REALS (needs no equality type)"
  (realListEq (reverse1 [1.5,2.5,3.5], [3.5,2.5,1.5]));
check "reverse1 on strings" (reverse1 ["a","b","c"] = ["c","b","a"]);
check "reverse1 nil" (reverse1 ([]:int list) = []);
check "reverse1 agrees with rev" (List.all (fn l => reverse1 l = rev l) samples);

(* ---------- 05_higher_order ---------- *)
use "05_higher_order.sml";
section "05 higher-order and curried functions";
check "square 7 = 49" (square 7 = 49);
check "apply(square,[2,3,4]) = [4,9,16]" (apply(square,[2,3,4]) = [4,9,16]);
check "apply(double,[1,3,5,7])" (apply(double,[1,3,5,7]) = [2,6,10,14]);
check "apply(f,[]) = []" (apply(square,[]) = []);
check "apply with anonymous function" (apply(fn x => x+1,[1,2,3]) = [2,3,4]);
check "apply agrees with built-in map"
  (List.all (fn l => apply(square,l) = map square l) samples);
check "map square [1,2,3] = [1,4,9]" (map square [1,2,3] = [1,4,9]);
check "exp(2,10) = 1024" (exp(2,10) = 1024);
check "exp(5,0) = 1" (exp(5,0) = 1);
check "exp1 2 10 = 1024" (exp1 2 10 = 1024);
check "exp1 (curried) = exp (tupled) on grid"
  (List.all (fn (x,y) => exp1 x y = exp(x,y))
            (cross ([0,1,2,3,5],[0,1,2,3,4])));
check "powersOf3 4 = 81" (powersOf3 4 = 81);
check "powersOf3 0 = 1" (powersOf3 0 = 1);
check "powersOf10 3 = 1000" (powersOf10 3 = 1000);
check "apply powersOf3 [0,1,2,3] = [1,3,9,27]"
  (apply(powersOf3,[0,1,2,3]) = [1,3,9,27]);

(* ---------- 06_datatypes ---------- *)
use "06_datatypes.sml";
section "06 datatypes: Nat";
val nums = [0,1,2,3,4,5,6];
val one = Suc Zero;
check "plus 1 1 = 2" (plus one one = Suc (Suc Zero));
check "times 1 1 = 1" (times one one = one);
check "natint 3" (natint (Suc(Suc(Suc Zero))) = 3);
check "natint Zero = 0" (natint Zero = 0);
check "intnat 3" (intnat 3 = Suc(Suc(Suc Zero)));
check "intnat 0 = Zero" (intnat 0 = Zero);
check "natint (intnat n) = n for 0..6"
  (List.all (fn n => natint (intnat n) = n) nums);
check "plus matches + on 0..6 grid"
  (List.all (fn (a,b) => natint (plus (intnat a) (intnat b)) = a + b)
            (cross (nums, nums)));
check "times matches * on 0..6 grid"
  (List.all (fn (a,b) => natint (times (intnat a) (intnat b)) = a * b)
            (cross (nums, nums)));
check "plus is commutative on grid"
  (List.all (fn (a,b) => plus (intnat a) (intnat b) = plus (intnat b) (intnat a))
            (cross (nums, nums)));
check "times by Zero is Zero" (times (intnat 5) Zero = Zero);
check "plus Zero n = n" (plus Zero (intnat 4) = intnat 4);

(* ---------- 07_binary_trees ---------- *)
use "07_binary_trees.sml";
section "07 binary trees";
(* lookup (slide 49) *)
check "lookup(Tree,6) = true" (lookup(Tree,6));
check "lookup(Tree,1) = false" (not (lookup(Tree,1)));
check "lookup(Tree,9) = false" (not (lookup(Tree,9)));
check "lookup(Tree,8) = true" (lookup(Tree,8));
check "lookup(btempty,6) = false" (not (lookup(btempty,6)));
check "lookup(Tree1,3)" (lookup(Tree1,3));
check "lookup(Tree3,12)" (lookup(Tree3,12));
check "lookup(Tree3,5) = false" (not (lookup(Tree3,5)));

(* subtrees and label (slide 53) *)
check "label Tree = 2" (label Tree = 2);
check "label Tree1 = 3" (label Tree1 = 3);
check "left_subtree Tree = btempty" (left_subtree Tree = btempty);
check "label (right_subtree Tree) = 3" (label (right_subtree Tree) = 3);
check "right_subtree btempty = btempty" (right_subtree (btempty:int BinaryTree) = btempty);
check "left_subtree btempty = btempty" (left_subtree (btempty:int BinaryTree) = btempty);
check "label (left_subtree Expression) = *" (label (left_subtree Expression) = "*");
check "label btempty raises label_has_nil_argument"
  ((ignore (label (btempty:int BinaryTree)); false)
   handle label_has_nil_argument => true);

(* traversals on int tree *)
check "inorder Tree" (inorder Tree = [2,3,5,6,7,8]);
check "preorder Tree" (preorder Tree = [2,3,7,6,5,8]);
check "postorder Tree" (postorder Tree = [5,6,8,7,3,2]);
check "inorder btempty = []" (inorder (btempty:int BinaryTree) = []);
check "inorder Tree3 = [4,7,12]" (inorder Tree3 = [4,7,12]);
check "preorder Tree2 = [5,1]" (preorder Tree2 = [5,1]);
check "postorder Tree1 = [3]" (postorder Tree1 = [3]);

(* traversals on the expression tree (slides 51-52) *)
check "inorder Expression"
  (inorder Expression = ["2","+","5","*","3","*","4","+","1","*","6"]);
check "preorder Expression"
  (preorder Expression = ["+","*","+","2","5","*","3","4","*","1","6"]);
check "postorder Expression"
  (postorder Expression = ["2","5","+","3","4","*","*","1","6","*","+"]);
check "preorder Tree4 starts with root *" (hd (preorder Tree4) = "*");
check "inorder Tree4 has 11 nodes" (length (inorder Tree4) = 11);

(* traversal invariant: all traversals contain the same nodes *)
check "traversals are permutations of each other (Tree)"
  (isort (preorder Tree) = isort (inorder Tree)
   andalso isort (postorder Tree) = isort (inorder Tree));

(* extensions *)
check "evalExpr Expression = (2+5)*(3*4)+(1*6) = 90" (evalExpr Expression = 90);
check "evalExpr single leaf" (evalExpr (bt("7",btempty,btempty)) = 7);
raises "evalExpr rejects unsupported operator" (fn () => evalExpr Tree4);

val lists = [[5,3,8,1,4,7,9],[1,2,3,4,5],[5,4,3,2,1],[2],[],[4,4,2,2]];
fun build l = List.foldl (fn (x,t) => insert(x,t)) btempty l;
check "inorder of a BST built by insert is sorted"
  (List.all (fn l => inorder (build l) = isort l) lists);
check "lookup finds every inserted element"
  (List.all (fn l => List.all (fn x => lookup(build l, x)) l) lists);
check "lookup rejects a missing element"
  (List.all (fn l => not (lookup(build l, 100))) lists);

summary ();
