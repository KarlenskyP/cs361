% Topic 03: propositional logic program.  Source: Prolog slides 20 and 26.
% Slide notation  c <- a,b  is written  c :- a, b.  in Prolog.
% Goal c is proved by resolution: c -> a,b -> e,f,b -> empty clause.
:- module(propositional, [a/0, b/0, c/0, d/0, e/0, f/0]).

% d has no clauses: declaring it dynamic lets us demonstrate the
% closed world assumption (slide 31) - it fails instead of raising an error.
:- dynamic d/0.

e.
f.
b.
c :- a, b.
a :- e, f.
