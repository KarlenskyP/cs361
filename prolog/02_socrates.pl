% Topic 02: Aristotles syllogism / modus ponens with variables.

%   man(X) -> mortal(X).   man(socrates).   Goal: mortal(socrates).
:- module(socrates, [man/1, mortal/1]).

man(socrates).
mortal(X) :- man(X).
