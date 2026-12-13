% Topic 04: logic program with variables (British royal family).
% Source: Prolog slides 21, 22, 27, 28.   p(X,Y): X is a parent of Y.
% g(X,Y): X is a grandparent of Y.
:- module(family, [p/2, g/2]).

p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

g(X, Y) :- p(X, Z), p(Z, Y).
