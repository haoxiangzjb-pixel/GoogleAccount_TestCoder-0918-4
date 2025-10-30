% 测试线性方程组求解函数
% 示例 1: 2x2 系统
A1 = [2, 1; 1, -1];
b1 = [3; 0];
x1 = solve_linear_system(A1, b1);
fprintf('示例 1 解: x = [%.2f; %.2f]\n', x1(1), x1(2));

% 验证解
res1 = A1 * x1 - b1;
fprintf('验证 (A*x - b): [%.2e; %.2e]\n', res1(1), res1(2));

% 示例 2: 3x3 系统
A2 = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
b2 = [1; -2; 0];
x2 = solve_linear_system(A2, b2);
fprintf('\n示例 2 解: x = [%.2f; %.2f; %.2f]\n', x2(1), x2(2), x2(3));

% 验证解
res2 = A2 * x2 - b2;
fprintf('验证 (A*x - b): [%.2e; %.2e; %.2e]\n', res2(1), res2(2), res2(3));