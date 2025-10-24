% База фактов о семье

% Мужчины
male(иван).
male(петр).
male(сергей).
male(андрей).
male(михаил).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).

% Родительские отношения
parent(иван, петр).
parent(иван, ольга).
parent(мария, петр).
parent(мария, ольга).
parent(петр, анна).
parent(петр, сергей).
parent(ольга, анна).
parent(ольга, сергей).
parent(сергей, екатерина).
parent(анна, екатерина).
parent(андрей, михаил).
parent(татьяна, михаил).

% Правила
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandfather(Grandfather, Grandchild) :- parent(Grandfather, X), parent(X, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- parent(Grandmother, X), parent(X, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Brother, Sibling) :- sibling(Brother, Sibling), male(Brother).
sister(Sister, Sibling) :- sibling(Sister, Sibling), female(Sister).