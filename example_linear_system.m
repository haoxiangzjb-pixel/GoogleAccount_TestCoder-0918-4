% 示例：使用 solve_linear_system 函数求解线性方程组
%
% 示例1: 求解以下线性方程组
% 2x + y = 3
% x - y = 0
%
% 对应矩阵形式:
% A = [2 1; 1 -1]
% b = [3; 0]

% 定义系数矩阵A和常数向量b
A = [2 1; 1 -1];
b = [3; 0];

% 调用函数求解
x = solve_linear_system(A, b);

% 显示结果
fprintf('方程组的解为:\n');
fprintf('x1 = %.4f\n', x(1));
fprintf('x2 = %.4f\n', x(2));

% 验证解的正确性
verification = A * x;
fprintf('\n验证 A*x = b:\n');
fprintf('计算结果: [%.4f; %.4f]\n', verification(1), verification(2));
fprintf('期望结果: [%.4f; %.4f]\n', b(1), b(2));

% 示例2: 三元线性方程组
% 3x + 2y - z = 1
% 2x - 2y + 4z = -2
% -x + 0.5y - z = 0

fprintf('\n\n示例2: 三元线性方程组\n');
A2 = [3 2 -1; 2 -2 4; -1 0.5 -1];
b2 = [1; -2; 0];

x2 = solve_linear_system(A2, b2);

fprintf('方程组的解为:\n');
for i = 1:length(x2)
    fprintf('x%d = %.4f\n', i, x2(i));
end

% 验证解
verification2 = A2 * x2;
fprintf('\n验证 A*x = b:\n');
for i = 1:length(b2)
    fprintf('%.4f = %.4f\n', verification2(i), b2(i));
end