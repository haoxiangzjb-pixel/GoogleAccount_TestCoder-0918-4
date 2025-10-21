function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数：系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵是否奇异
    if rcond(A) < eps
        warning('系数矩阵接近奇异，解可能不准确');
    end
    
    % 求解线性方程组
    x = A \ b;  % 使用MATLAB的左除运算符求解
    
    % 输出解的信息
    fprintf('线性方程组已求解完成\n');
    fprintf('解向量 x = \n');
    disp(x);
    
    % 验证解的正确性
    residual = A * x - b;
    fprintf('残差向量 (Ax - b) = \n');
    disp(residual);
    fprintf('残差范数: %f\n', norm(residual));
end

% 示例用法
function demo()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 3x3线性方程组
    % 2x + y - z = 8
    % -3x - y + 2z = -11
    % -2x + y + 2z = -3
    A1 = [2, 1, -1; -3, -1, 2; -2, 1, 2];
    b1 = [8; -11; -3];
    
    fprintf('\n示例1:\n');
    x1 = solve_linear_system(A1, b1);
    
    % 示例2: 2x2线性方程组
    % 3x + 2y = 7
    % x + 4y = 9
    A2 = [3, 2; 1, 4];
    b2 = [7; 9];
    
    fprintf('\n示例2:\n');
    x2 = solve_linear_system(A2, b2);
end