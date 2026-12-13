% Topic 06: who talks with whom (unification, evaluation, backtracking).
:- module(talk, [speaks/2, talkswith/2]).

speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :-
    speaks(Person1, L),
    speaks(Person2, L),
    Person1 \= Person2.
