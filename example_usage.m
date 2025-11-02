% 示例：使用 solve_linear_system 函数求解线性方程组
% 方程组：
% 2x + 3y = 7
% 4x - y = 1

% 定义系数矩阵 A 和常数向量 b
A = [2, 3;
     4, -1];
b = [7; 1];

% 调用函数求解
x = solve_linear_system(A, b);

% 显示结果
fprintf('线性方程组的解为:\n');
fprintf('x = %.4f\n', x(1));
fprintf('y = %.4f\n', x(2));

% 验证解
verification = A * x;
fprintf('\n验证 A*x = b:\n');
fprintf('计算结果: [%.4f, %.4f]^T\n', verification(1), verification(2));
fprintf('期望结果: [%.4f, %.4f]^T\n', b(1), b(2));