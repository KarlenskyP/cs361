% Topic 02: Aristotles syllogism / modus ponens with variables.

:- module(socrates, [man/1, mortal/1]).

man(socrates).
mortal(X) :- man(X).
