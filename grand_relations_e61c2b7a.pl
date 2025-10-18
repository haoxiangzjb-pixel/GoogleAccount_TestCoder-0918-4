% 定义基本的父子/母子关系
parent(tom, bob).
parent(tom, liz).
parent(bob, pat).
parent(bob, jim).
parent(pat, jim).

% 定义父亲关系
father(X, Y) :- parent(X, Y), male(X).

% 定义母亲关系
mother(X, Y) :- parent(X, Y), female(X).

% 定义男性
male(tom).
male(bob).
male(pat).
male(jim).

% 定义女性
female(liz).

% 定义祖父关系：X是Y的祖父，如果X是Z的父亲，且Z是Y的父/母亲
grandfather(X, Z) :- father(X, Y), parent(Y, Z).

% 定义祖母关系：X是Y的祖母，如果X是Z的母亲，且Z是Y的父/母亲
grandmother(X, Z) :- mother(X, Y), parent(Y, Z).

% 定义祖父母关系：X是Y的祖父母，如果X是Y的祖父或祖母
grandparent(X, Z) :- grandfather(X, Z); grandmother(X, Z).

% 定义孙子/孙女关系（反向关系）
grandchild(X, Z) :- grandparent(Z, X).

% 定义曾祖父/曾祖母关系（如果需要更远的祖先关系）
greatgrandfather(X, Z) :- father(X, Y), grandparent(Y, Z).
greatgrandmother(X, Z) :- mother(X, Y), grandparent(Y, Z).