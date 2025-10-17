function x = solve_linear_system_random(A, b)
% SOLVE_LINEAR_SYSTEM_RANDOM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solve_linear_system_random(A, b);

    % 检查输入矩阵的维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵是否奇异
    if rcond(A) < 1e-12
        warning('系数矩阵接近奇异，解可能不准确');
    end
    
    % 使用左除运算符求解线性方程组
    x = A \ b;
    
end