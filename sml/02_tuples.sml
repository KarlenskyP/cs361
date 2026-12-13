(* Topic 02: tuples. Source: SML slides 22-23. *)
val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");

(* Component access with #i, e.g. #1 t1, #2 (#2 t2), #3 t3.
   #4 t3 is a compile-time type error (t3 has only 3 components). *)
