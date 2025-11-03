% 定义父子关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则：如果X是Y的母亲，Y是Z的父亲或母亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系规则：X是Z的祖父母，如果X是Z的祖父或祖母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别事实（如果需要的话）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 定义孙子/孙女关系规则：Z是X的孙子或孙女，如果X是Z的祖父母
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义兄弟姐妹关系辅助规则
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.