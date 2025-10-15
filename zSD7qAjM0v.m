function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if size(A, 1) ~= size(A, 2)
        warning('系数矩阵不是方阵，使用最小二乘法求解');
        solution = A \ b;  % 使用最小二乘法求解
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，使用伪逆求解');
            solution = pinv(A) * b;
        else
            % 使用高斯消元法求解
            solution = A \ b;
        end
    end
end

% 示例用法
function example_usage()
    % 示例1: 求解方程组
    % 2x + 3y = 7
    % x - y = 1
    A1 = [2, 3; 1, -1];
    b1 = [7; 1];
    sol1 = solve_linear_system(A1, b1);
    fprintf('示例1解: x=%.2f, y=%.2f\n', sol1(1), sol1(2));
    
    % 验证解
    fprintf('验证: A*x = [%.2f; %.2f], b = [%.2f; %.2f]\n', A1*sol1(1:2), b1(1), b1(2));
    
    % 示例2: 三元方程组
    % x + 2y + 3z = 9
    % 2x - y + z = 8
    % 3x - z = 3
    A2 = [1, 2, 3; 2, -1, 1; 3, 0, -1];
    b2 = [9; 8; 3];
    sol2 = solve_linear_system(A2, b2);
    fprintf('示例2解: x=%.2f, y=%.2f, z=%.2f\n', sol2(1), sol2(2), sol2(3));
end