e.
f.
b.
c :- a, b.
a :- e, f.

p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

g(X, Y) :- p(X, Z), p(Z, Y).

likes(john, mary).
likes(mary, sue).
likes(mary, tom).

f(0, 1).
f(X, 5) :- X > 0.

g_func(X, Y) :- Y is 2 * X.

speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :- 
    speaks(Person1, L), 
    speaks(Person2, L), 
    Person1 \= Person2.

factorial(0, 1).
factorial(N, Result) :- 
    N > 0, 
    M is N - 1, 
    factorial(M, SubResult), 
    Result is N * SubResult.

fib(0, 1).
fib(1, 1).
fib(N, R) :- 
    N > 1, 
    N1 is N - 1, 
    N2 is N - 2, 
    fib(N1, R1), 
    fib(N2, R2), 
    R is R1 + R2.

my_member(X, [X|_]).
my_member(X, [_|Y]) :- my_member(X, Y).

my_append([], X, X).
my_append([H|T], Y, [H|Z]) :- my_append(T, Y, Z).

check(Goal) :-
    write(Goal), write(' -> '),
    (call(Goal) -> writeln('true') ; writeln('false')).

run :-
    check(c),
    check(a),
    check(g(victoria, george5)),
    check(g(george5, elizabeth2)),
    check(g(george5, victoria)),
    check(likes(mary, sue)),
    check(likes(mary, john)),
    check(f(0, 1)),
    check(f(10, 5)),
    check(g_func(4, 8)),
    check(talkswith(bob, mary)),
    check(talkswith(bob, allen)),
    check(factorial(0, 1)),
    check(factorial(4, 24)),
    check(fib(0, 1)),
    check(fib(5, 8)),
    check(my_member(b, [a, b, c])),
    check(my_member(z, [a, b, c])),
    check(my_append([a, b], [c], [a, b, c])),
    check(my_append([], [1, 2], [1, 2])),
    halt.

:- initialization(run).
