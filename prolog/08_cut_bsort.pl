% Topic 08: the cut and bubble sort.  Source: Prolog slides 41-42.
:- module(cut_demo, [f_cut/2, bsort/2]).
:- use_module(library(lists)).     % append/3 for bsort

% Slide 41 writes the cut version as  f(0,1) :- !.  f(X,5) :- .
% The second clause is not valid syntax; the intended program is:
f_cut(0, 1) :- !.
f_cut(_, 5).

% Slide 42: bubble sort.  Swap the first adjacent out-of-order pair, cut,
% recurse; when no such pair exists the list is sorted.
bsort(L, S) :-
    append(U, [A,B|V], L), B < A, !,
    append(U, [B,A|V], M),
    bsort(M, S).
bsort(L, L).
