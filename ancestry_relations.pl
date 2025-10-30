% 定义父子关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖父关系规则
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 定义祖母关系规则
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).