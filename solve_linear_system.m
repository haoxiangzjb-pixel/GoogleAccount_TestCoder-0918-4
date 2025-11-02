function [x, flag] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   flag - 求解状态 (1=成功, 0=无解, -1=无穷解)

    [m, n] = size(A);
    
    % 检查矩阵维度是否匹配
    if length(b) ~= m
        error('矩阵A的行数与向量b的长度不匹配');
    end
    
    % 计算增广矩阵的秩
    Ab = [A, b];
    rank_A = rank(A);
    rank_Ab = rank(Ab);
    
    % 判断解的情况
    if rank_A ~= rank_Ab
        % 无解情况
        x = [];
        flag = 0;
        fprintf('线性方程组无解\n');
    elseif rank_A == n
        % 唯一解情况
        x = A \ b;  % 使用MATLAB内置的左除运算求解
        flag = 1;
        fprintf('线性方程组有唯一解\n');
    else
        % 无穷解情况
        x = A \ b;  % 返回一个特解
        flag = -1;
        fprintf('线性方程组有无穷多解，返回一个特解\n');
    end
end

% 示例用法
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 唯一解
    fprintf('\n示例1: 唯一解\n');
    A1 = [2, 1; 1, -1];
    b1 = [3; 0];
    [x1, flag1] = solve_linear_system(A1, b1);
    if flag1 == 1
        fprintf('解为: x1 = %.2f, x2 = %.2f\n', x1(1), x1(2));
    end
    
    % 示例2: 无解
    fprintf('\n示例2: 无解\n');
    A2 = [1, 1; 2, 2];
    b2 = [1; 3];
    [x2, flag2] = solve_linear_system(A2, b2);
    
    % 示例3: 无穷解
    fprintf('\n示例3: 无穷解\n');
    A3 = [1, 1; 2, 2];
    b3 = [2; 4];
    [x3, flag3] = solve_linear_system(A3, b3);
    if flag3 == -1
        fprintf('一个特解为: x1 = %.2f, x2 = %.2f\n', x3(1), x3(2));
    end
end