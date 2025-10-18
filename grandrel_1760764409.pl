% 定义父母关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
% X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系规则（更通用的版本，可处理任意代数的祖先）
% X是Y的祖先，如果X是Y的直接父母
ancestor(X, Y) :- parent(X, Y).
% X是Y的祖先，如果存在Z，使得X是Z的祖先，且Z是Y的父母
ancestor(X, Y) :- ancestor(X, Z), parent(Z, Y).

% 定义祖父（男性祖父母）关系
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 定义祖母（女性祖父母）关系
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 性别定义示例
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 可选：定义孙子/孙女关系（反向关系）
grandchild(Z, X) :- grandparent(X, Z).