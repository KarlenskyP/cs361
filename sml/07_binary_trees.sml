(* Topic 07: binary trees, lookup, traversals, exceptions.
   Source: SML slides 48-55. *)

datatype 'a BinaryTree = btempty
                       | bt of 'a * 'a BinaryTree * 'a BinaryTree;

(* Slide 53 *)
fun left_subtree btempty = btempty
  | left_subtree(bt(_,left,_)) = left;

fun right_subtree btempty = btempty
  | right_subtree(bt(_,_,right)) = right;

exception label_has_nil_argument;

fun label btempty = raise label_has_nil_argument
  | label(bt(value,_,_)) = value;

(* Slide 49: lookup in a binary search tree of ints *)
fun lookup (btempty, _) = false
  | lookup (bt(root:int,left,right), x:int) =
      if (x = root) then true
      else (if (x <= root) then lookup(left,x)
            else lookup(right,x));

(* Slide 50: the three traversals *)
fun inorder (btempty) = []
  | inorder (bt(root:'a,left,right)) =
      inorder(left) @ (root :: inorder(right));

fun preorder (btempty) = []
  | preorder (bt(root:'a,left,right)) =
      root :: (preorder(left) @ preorder(right));

fun postorder (btempty) = []
  | postorder (bt(root:'a,left,right)) =
      (postorder(left) @ postorder(right)) @ (root :: []);

(* Sample trees from slides 48, 51, 53-54 *)
val Tree = bt(2,btempty,
              bt(3,btempty,
                 bt(7,bt(6,bt(5,btempty,btempty),
                         btempty),
                    bt(8,btempty,btempty))));

val Tree1 = bt(3,btempty,btempty);
val Tree2 = bt(5,bt(1,btempty,btempty),btempty);
val Tree3 = bt(7,bt(4,btempty,btempty),
               bt(12,btempty,btempty));

val Tree4 = bt("*",
                bt("/",
                   bt("-",bt("7",btempty,btempty),
                          bt("a",btempty,btempty)),
                   bt("5",btempty,btempty)),
                bt("exp",
                   bt("+",bt("a",btempty,btempty),
                          bt("b",btempty,btempty)),
                   bt("3",btempty,btempty)));

val Expression = bt("+",
                    bt("*",
                       bt("+",
                          bt("2",btempty,btempty),
                          bt("5",btempty,btempty)),
                       bt("*",
                          bt("3",btempty,btempty),
                          bt("4",btempty,btempty))),
                    bt("*",
                       bt("1",btempty,btempty),
                       bt("6",btempty,btempty)));

fun evalExpr btempty = 0
  | evalExpr (bt(v,btempty,btempty)) = valOf (Int.fromString v)
  | evalExpr (bt("+",l,r)) = evalExpr l + evalExpr r
  | evalExpr (bt("*",l,r)) = evalExpr l * evalExpr r
  | evalExpr _ = raise Fail "unsupported expression";

(* BST insertion, used by the tests to build random-ish trees. *)
fun insert (x:int, btempty) = bt(x,btempty,btempty)
  | insert (x, bt(r,l,rt)) =
      if x <= r then bt(r, insert(x,l), rt)
      else bt(r, l, insert(x,rt));
