
:- use_module(library(plunit)).
:- use_module(library(lists)).
:- use_module(library(aggregate)).
:- use_module('01_likes', []).
:- use_module('02_socrates', []).
:- use_module('03_propositional', []).
:- use_module('04_family', []).
:- use_module('05_functions', []).
:- use_module('06_talkswith', []).
:- use_module('07_lists', []).
:- use_module('08_cut_bsort', []).


% Topics 01-04, 06: logic programs

:- begin_tests(logic_programs).

test(likes, [nondet]) :-
    likes:likes(john, mary),
    \+ likes:likes(mary, john),
    findall(X, likes:likes(mary, X), [sue, tom]),
    findall(X, likes:likes(X, mary), [john]),
    findall(X-Y, likes:likes(X, Y), [john-mary, mary-sue, mary-tom]).

test(socrates_syllogism, [nondet]) :-
    socrates:man(socrates),
    socrates:mortal(socrates),
    \+ socrates:mortal(plato),
    findall(X, socrates:mortal(X), [socrates]).

test(propositional_program, [nondet]) :-
    forall(member(G, [e, f, b, a, c]), propositional:G),
    \+ propositional:d.

test(family_grandparents, [nondet]) :-
    forall(member(X-Y, [victoria-george5, edward7-george6,
                        alexandra-george6, george5-elizabeth2]),
           family:g(X, Y)),
    \+ family:g(george5, victoria),
    \+ family:g(victoria, edward7),
    \+ family:g(victoria, george6),
    findall(Z, family:g(victoria, Z), [george5]),
    findall(Z, family:g(Z, george6), L0), msort(L0, [alexandra, edward7]),
    setof(A-B, family:g(A, B), [alexandra-george6, edward7-george6,
                                george5-elizabeth2, victoria-george5]),
    aggregate_all(count, family:p(_, _), 5).

test(talkswith_backtracking, [nondet]) :-
    talk:talkswith(bob, mary),
    \+ talk:talkswith(bob, allen),
    \+ talk:talkswith(mary, mary),
    findall(W, talk:talkswith(W, allen), [mary]),
    setof(A-B, talk:talkswith(A, B),
          [allen-mary, bob-mary, mary-allen, mary-bob]),
    forall(talk:talkswith(P, Q), talk:talkswith(Q, P)).

:- end_tests(logic_programs).


% Topic 05: functions as relations

:- begin_tests(functions).

test(f_and_g, [nondet]) :-
    functions:f(0, 1), functions:f(3, 5),
    \+ functions:f(-1, _), \+ functions:f(0, 5),
    functions:g(21, 42), functions:g(0, 0),
    functions:g(2.5, Y), Y =:= 5.0.

test(factorial, [nondet]) :-
    forall(member(N-R, [0-1, 1-1, 4-24, 5-120, 10-3628800]),
           ( functions:factorial(N, R0), R0 =:= R )),
    \+ functions:factorial(-1, _),
    \+ functions:factorial(5, 121),
    forall(between(1, 10, K),
           ( M is K-1, functions:factorial(K, A), functions:factorial(M, B),
             A =:= K*B )).

test(fibonacci, [nondet]) :-
    findall(R, ( between(0, 10, N), once(functions:fib(N, R)) ),
            [1,1,2,3,5,8,13,21,34,55,89]),
    forall(between(2, 15, K),              % fib(n) = fib(n-1) + fib(n-2)
           ( K1 is K-1, K2 is K-2,
             once(functions:fib(K, A)), once(functions:fib(K1, B)),
             once(functions:fib(K2, C)), A =:= B+C )).

:- end_tests(functions).


% Topic 07: lists

:- begin_tests(lists).

test(member_and_append, [nondet]) :-
    lists_demo:member(b, [a,b,c]),
    \+ lists_demo:member(z, [a,b,c]),
    \+ lists_demo:member(a, []),
    findall(X, lists_demo:member(X, [a,b,c]), [a,b,c]),
    lists_demo:append([1,2], [3,4], [1,2,3,4]),
    lists_demo:append1([english, russian], [spanish], [english, russian, spanish]),
    lists_demo:append([1,2], T, [1,2,3,4]), T == [3,4],
    findall(P-S, lists_demo:append(P, S, [1,2]),
            [[]-[1,2], [1]-[2], [1,2]-[]]).

test(append_agrees_with_library, [nondet]) :-
    forall(( member(A, [[], [1], [1,2,3]]), member(B, [[], [9], [8,7]]) ),
           ( lists_demo:append(A, B, R1), lists_demo:append1(A, B, R2),
             lists:append(A, B, R3), R1 == R2, R2 == R3 )).

test(builtin_list_predicates, [nondet]) :-
    length([a,b,c], 3), length([], 0),
    reverse([1,2,3], [3,2,1]),
    sort([3,1,2,1], [1,2,3]), msort([3,1,2,1], [1,1,2,3]),
    [H|T] = [1,2,3], H == 1, T == [2,3],
    [_,_,Y] = [a,b,c], Y == c.

:- end_tests(lists).


% Topic 08: cut and bubble sort

:- begin_tests(cut_bsort).

test(cut_f, [nondet]) :-
    cut_demo:f_cut(0, 1), cut_demo:f_cut(7, 5),
    findall(Y, cut_demo:f_cut(0, Y), [1]),     % the cut makes it deterministic
    % documented pitfall: the cut version also accepts these
    cut_demo:f_cut(0, 5), cut_demo:f_cut(-1, 5).

test(bsort_examples, [nondet]) :-              % slide 42
    forall(member(In-Out, [[5,2,3,1]-[1,2,3,5], []-[], [7]-[7],
                           [1,2,3]-[1,2,3], [5,4,3,2,1]-[1,2,3,4,5],
                           [3,1,3,2]-[1,2,3,3], [2,2,2]-[2,2,2],
                           [2,-3,1.5,0]-[-3,0,1.5,2]]),
           findall(S, cut_demo:bsort(In, S), [Out])).

% exhaustive
test(bsort_all_permutations_of_1_to_5, [nondet]) :-
    numlist(1, 5, Sorted),
    forall(permutation(Sorted, P), ( cut_demo:bsort(P, S), S == Sorted )).

% property: agrees with msort and preserves length
test(bsort_agrees_with_msort, [nondet]) :-
    forall(member(L, [[], [1], [2,1], [3,3,1], [9,8,7,6,5,4,3,2,1,0],
                      [4,1,4,1,4,1], [10,-5,3,0,-5,10], [1,2,3,4,5,6,7,8]]),
           ( msort(L, M), cut_demo:bsort(L, S), S == M,
             length(L, N), length(S, N) )).

:- end_tests(cut_bsort).


% Built-ins, arithmetic, type checks and unification 

:- begin_tests(language).

test(arithmetic, [nondet]) :-
    forall(member([E, V], [[4+5, 9], [2+3*4, 14], [2^3, 8], [7 mod 3, 1],
                           [abs(-4), 4], [min(2,7), 2], [max(2,7), 7],
                           [sqrt(16), 4]]),
           ( R is E, R =:= V )),
    S is sin(pi/2), abs(S-1.0) < 1.0e-9.

test(comparisons_and_types, [nondet]) :-
    1+2 =:= 3, 3 =\= 4, 2 =< 2, 3 >= 2, \+ 2 < 2, a \== b, \+ 3 = 1+2,
    number(5), integer(5), float(2.5), \+ float(5), atom(foo),
    string("Hello"), var(_), X = 1, nonvar(X).

test(unification, [nondet]) :-
    brotherof(john, X) = brotherof(Y, bill), X == bill, Y == john,
    b = b,
    \+ f(a) = g(a),
    \+ f(a, b) = f(a),
    f(P, g(Q)) = f(1, g(2)), P == 1, Q == 2,
    [H|T] = [1,2,3], H == 1, T == [2,3],
    \+ unify_with_occurs_check(Z, f(Z)),
    man(M) = man(socrates), M == socrates.

:- end_tests(language).