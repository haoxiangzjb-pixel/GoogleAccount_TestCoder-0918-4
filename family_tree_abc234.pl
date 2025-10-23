% База фактов о семье (Family facts in Prolog)

% Предикаты для обозначения родителей
% parent(родитель, ребенок)
parent(anna, bob).
parent(anna, cathy).
parent(mike, bob).
parent(mike, cathy).
parent(bob, dave).
parent(bob, eve).
parent(jane, dave).
parent(jane, eve).
parent(cathy, frank).
parent(cathy, grace).
parent(tom, frank).
parent(tom, grace).

% Предикаты для обозначения пола
% male(имя) и female(имя)
male(mike).
male(bob).
male(dave).
male(frank).
female(anna).
female(cathy).
female(jane).
female(eve).
female(grace).

% Правила для определения родственных связей
% father(отец, ребенок)
father(Father, Child) :- parent(Father, Child), male(Father).

% mother(мать, ребенок)
mother(Mother, Child) :- parent(Mother, Child), female(Mother).

% grandparent(бабушка/дедушка, внук/внучка)
grandparent(GrandParent, GrandChild) :- parent(GrandParent, X), parent(X, GrandChild).

% sibling(брат/сестра, брат/сестра)
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% aunt(тетя, племянник/племянница)
aunt(Aunt, Person) :- female(Aunt), parent(Parent, Person), sibling(Aunt, Parent).

% uncle(дядя, племянник/племянница)
uncle(Uncle, Person) :- male(Uncle), parent(Parent, Person), sibling(Uncle, Parent).