% Topic 01: facts and queries.  
% Query examples:  ?- likes(mary, X).      ?- likes(X, mary).
:- module(likes, [likes/2]).

likes(john, mary).
likes(mary, sue).
likes(mary, tom).
