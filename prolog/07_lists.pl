% Topic 07: list processing.  Source: Prolog slides 38-40.
% member/2 and append/3 also exist in library(lists); the local versions
% below are the slides' definitions and shadow the library inside this module.
% append1/3 is the slide's second name for append (slide 40 has a typo:
% its base case is named append, its recursive case append1).
:- module(lists_demo, [member/2, append/3, append1/3]).

member(X, [X|_]).
member(X, [_|Y]) :- member(X, Y).

append([], X, X).
append([H|T], Y, [H|Z]) :- append(T, Y, Z).

append1([], X, X).
append1([H|T], Y, [H|Z]) :- append1(T, Y, Z).
