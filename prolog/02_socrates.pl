% Topic 02: Aristotle's syllogism / modus ponens with variables.
% Source: Prolog slides 7 and 10.
%   man(X) -> mortal(X).   man(socrates).   Goal: mortal(socrates).
:- module(socrates, [man/1, mortal/1]).

man(socrates).
mortal(X) :- man(X).
