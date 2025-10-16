% Определение полов
male(alex).
male(bob).
male(charlie).
male(david).
female(anna).
female(beth).
female(cathy).
female(diana).

% Факты о родителях
parent(alex, bob).
parent(alex, cathy).
parent(anna, bob).
parent(anna, cathy).
parent(bob, david).
parent(bob, diana).
parent(beth, david).
parent(beth, diana).

% Правила
father(Parent, Child) :-
    parent(Parent, Child),
    male(Parent).

mother(Parent, Child) :-
    parent(Parent, Child),
    female(Parent).

child(Child, Parent) :-
    parent(Parent, Child).

son(Child, Parent) :-
    child(Child, Parent),
    male(Child).

daughter(Child, Parent) :-
    child(Child, Parent),
    female(Child).

sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

brother(X, Y) :-
    sibling(X, Y),
    male(X).

sister(X, Y) :-
    sibling(X, Y),
    female(X).