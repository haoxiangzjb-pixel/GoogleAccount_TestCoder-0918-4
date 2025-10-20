% Prolog rules for grandparent-grandchild relationship

% Define parent relationships (example facts)
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% Define grandparent relationship
% X is grandparent of Z if X is parent of Y and Y is parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Define grandfather relationship (optional, if we want to distinguish)
grandfather(X, Z) :- grandparent(X, Z), male(X).

% Define grandmother relationship (optional, if we want to distinguish)
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Example gender facts (optional)
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).

% Query examples:
% ?- grandparent(tom, liz).  % Should return true
% ?- grandparent(tom, jim).  % Should return true
% ?- grandparent(bob, jim).  % Should return false