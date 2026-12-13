% Topic 08: the cut and bubble sort.  
:- module(cut_demo, [f_cut/2, bsort/2]).
:- use_module(library(lists)).     % append/3 for bsort

% Slide 41 
f_cut(0, 1) :- !.
f_cut(_, 5).

% Slide 42
bsort(L, S) :-
    append(U, [A,B|V], L), B < A, !,
    append(U, [B,A|V], M),
    bsort(M, S).
bsort(L, L).
