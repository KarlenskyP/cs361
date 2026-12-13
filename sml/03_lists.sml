(* Topic 03: lists and operations on lists. Source: SML slides 24-36.
   Built-ins used in the slides: hd, tl, ::, @, =, nil.
   NOTE: reverse is named reverse_if here because slide 35 (if/else version)
   and slide 38 (pattern version) both call it reverse. *)

(* Slide 31: concatenation *)
fun concat(x,y) = if x=[] then y
                  else hd(x)::concat(tl(x),y);

(* Slide 33: length *)
fun length(L) =
  if (L=nil) then 0
  else 1+length(tl(L));

(* Slide 34: double every element of an int list *)
fun doubleall(L) =
  if L=[] then []
  else (2*hd(L))::doubleall(tl(L));

(* Slide 35: reverse using @ and if/else. Needs an equality type
   (''a); it cannot be used on a real list. *)
fun reverse_if(L) =
  if L = nil then nil
  else reverse_if(tl(L)) @ [hd(L)];
