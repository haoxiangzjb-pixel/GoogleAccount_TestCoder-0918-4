% 定义父母关系的示例事实
parent(tom, bob).    % tom是bob的父母
parent(tom, liz).    % tom是liz的父母
parent(bob, ann).    % bob是ann的父母
parent(bob, pat).    % bob是pat的父母
parent(pat, jim).    % pat是jim的父母

% 定义祖父母关系规则
% X是Y的祖父母，如果X是Z的父母，且Z是Y的父母
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 定义孙子/孙女关系规则（祖父母关系的反向）
% X是Y的孙子/孙女，如果Y是X的祖父母
grandchild(X, Y) :- 
    grandparent(Y, X).

% 定义曾祖父母关系（可选的扩展）
greatgrandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).