% Topic 07: list processing.  

:- module(lists_demo, [member/2, append/3, append1/3]).

member(X, [X|_]).
member(X, [_|Y]) :- member(X, Y).

append([], X, X).
append([H|T], Y, [H|Z]) :- append(T, Y, Z).

append1([], X, X).
append1([H|T], Y, [H|Z]) :- append1(T, Y, Z).
