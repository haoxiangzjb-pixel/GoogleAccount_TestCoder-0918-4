% Prolog rules for grandparent-grandchild relationship

% Define parent relationship (example facts)
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% Grandparent rule: X is grandparent of Z if X is parent of Y and Y is parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Optional: Define grandchild relationship (inverse of grandparent)
grandchild(Z, X) :- grandparent(X, Z).