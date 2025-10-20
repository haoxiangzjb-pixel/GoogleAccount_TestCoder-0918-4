% База фактов о семье (Family facts database in Russian)

% Мужчины (Males)
male(иван).
male(андрей).
male(сергей).
male(михаил).
male(алексей).
male(дмитрий).

% Женщины (Females)
female(мария).
female(ольга).
female(екатерина).
female(анна).
female(татьяна).
female(юлия).

% Родители (Parents)
% Format: parent(родитель, ребенок) - parent(Parent, Child)
parent(иван, сергей).
parent(иван, екатерина).
parent(мария, сергей).
parent(мария, екатерина).
parent(андрей, алексей).
parent(ольга, алексей).
parent(сергей, дмитрий).
parent(сергей, юлия).
parent(татьяна, дмитрий).
parent(татьяна, юлия).

% Супруги (Spouses)
spouse(иван, мария).
spouse(мария, иван).
spouse(андрей, ольга).
spouse(ольга, андрей).
spouse(сергей, татьяна).
spouse(татьяна, сергей).

% Правила (Rules)
% Отец - это мужчина, которая является родителем
father(Father, Child) :- male(Father), parent(Father, Child).

% Мать - это женщина, которая является родителем
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Брат - это мужчина, который имеет общих родителей
brother(Brother, Person) :- male(Brother), 
    parent(Parent, Brother), 
    parent(Parent, Person), 
    Brother \= Person.

% Сестра - это женщина, которая имеет общих родителей
sister(Sister, Person) :- female(Sister), 
    parent(Parent, Sister), 
    parent(Parent, Person), 
    Sister \= Person.

% Дедушка - это отец родителя
grandfather(Grandfather, Grandchild) :- male(Grandfather), 
    parent(Grandfather, Parent), 
    parent(Parent, Grandchild).

% Бабушка - это мать родителя
grandmother(Grandmother, Grandchild) :- female(Grandmother), 
    parent(Grandmother, Parent), 
    parent(Parent, Grandchild).

% Родственник (any relative)
relative(X, Y) :- parent(X, Y).
relative(X, Y) :- parent(Y, X).
relative(X, Y) :- brother(X, Y).
relative(X, Y) :- sister(X, Y).