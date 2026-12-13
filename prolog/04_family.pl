% Topic 04: logic program with variables (British royal family).

:- module(family, [p/2, g/2]).

p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

g(X, Y) :- p(X, Z), p(Z, Y).
