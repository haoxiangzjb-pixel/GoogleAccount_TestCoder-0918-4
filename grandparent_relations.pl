% 定义父母关系的示例事实
% 父亲关系
father(abraham, homer).
father(homer, bart).
father(homer, lisa).
father(homer, maggie).
father(clancy, marge).

% 母亲关系
mother(mona, homer).
mother(marge, bart).
mother(marge, lisa).
mother(marge, maggie).
mother(jackie, marge).

% 定义parent规则（父母关系）
parent(X, Y) :- father(X, Y).
parent(X, Y) :- mother(X, Y).

% 定义grandparent规则（祖父母关系）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义grandchild规则（孙子/孙女关系）
grandchild(Z, X) :- grandparent(X, Z).

% 定义grandfather规则（祖父关系）
grandfather(X, Z) :- father(X, Y), parent(Y, Z); parent(X, Y), father(Y, Z).

% 定义grandmother规则（祖母关系）
grandmother(X, Z) :- mother(X, Y), parent(Y, Z); parent(X, Y), mother(Y, Z).

% 定义sibling规则（兄弟姐妹关系）- 用于额外的家族关系展示
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% 一些辅助查询规则
% 查找所有祖父母
find_all_grandparents(Result) :- findall(X, (grandparent(X, _), \+ member(X, Result)), Result).

% 查找特定人的所有祖父母
find_grandparents(Person, Result) :- findall(X, grandparent(X, Person), Result).

% 查找特定人的所有孙子/孙女
find_grandchildren(Person, Result) :- findall(X, grandparent(Person, X), Result).