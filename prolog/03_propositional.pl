% Topic 03: propositional logic program.  
% Slide notation  c <- a,b  is written  c :- a, b.  in Prolog.
% Goal c is proved by resolution: c -> a,b -> e,f,b -> empty clause.
:- module(propositional, [a/0, b/0, c/0, d/0, e/0, f/0]).


% (slide 31)
:- dynamic d/0.

e.
f.
b.
c :- a, b.
a :- e, f.
