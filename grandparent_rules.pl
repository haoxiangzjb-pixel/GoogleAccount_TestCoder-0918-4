% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系：如果X是Y的祖父母，则Y是X的孙子/孙女
grandchild(X, Z) :-
    grandparent(Z, X).

% 定义祖父关系：如果X是男性且是Y的祖父母
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 定义祖母关系：如果X是女性且是Y的祖父母
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 示例查询：
% ?- grandparent(tom, ann).  % tom是ann的祖父母吗？
% ?- grandparent(tom, jim).  % tom是jim的祖父母吗？
% ?- grandchild(jim, tom).   % jim是tom的孙子吗？