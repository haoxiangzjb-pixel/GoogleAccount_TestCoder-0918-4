% Prolog rules for grandparent-grandchild relationship

% Define parent relationship (example facts)
parent(john, mary).
parent(mary, alice).
parent(john, bob).
parent(bob, carol).
parent(alice, dave).

% Grandparent rule: X is grandparent of Z if X is parent of Y and Y is parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Optional: Define grandchild relationship (inverse of grandparent)
grandchild(Z, X) :- grandparent(X, Z).

% Additional helper rules
father(F, C) :- parent(F, C), male(F).
mother(M, C) :- parent(M, C), female(M).

% Gender facts for examples
male(john).
male(bob).
male(dave).
female(mary).
female(alice).
female(carol).