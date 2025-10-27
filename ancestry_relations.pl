% 定义父子关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, pat).
parent(bob, ann).
parent(pat, jim).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母（即祖父母）关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系规则
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义男性基本事实
male(tom).
male(bob).
male(pat).
male(jim).

% 定义女性基本事实
female(liz).
female(ann).