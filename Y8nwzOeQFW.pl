% Family facts in Prolog

% Parent relationships
parent(john, mary).
parent(john, david).
parent(mary, sarah).
parent(mary, james).
parent(david, lisa).
parent(elizabeth, john).
parent(michael, mary).
parent(michael, david).

% Male and female facts
male(john).
male(david).
male(james).
male(michael).
female(mary).
female(sarah).
female(lisa).
female(elizabeth).

% Derived relationships
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.