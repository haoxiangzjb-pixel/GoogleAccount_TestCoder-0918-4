% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的父母之一，则X是Z的祖母
% 为了简化，我们统一使用parent/2谓词，可以进一步细分male/1和female/1

% 祖先关系（递归定义）：直接父母关系或通过中间人形成的祖先关系
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 孙子/孙女关系（祖先关系的反向）
descendant(X, Z) :- ancestor(Z, X).