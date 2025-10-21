function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确或不存在');
            x = A \ b;  % 使用最小二乘解
        else
            x = A \ b;  % 使用MATLAB内置的高斯消元法
        end
    elseif m > n
        % 超定系统（方程个数多于未知数个数），使用最小二乘解
        fprintf('系统为超定系统，返回最小二乘解\n');
        x = A \ b;
    else
        % 欠定系统（方程个数少于未知数个数），使用最小范数解
        fprintf('系统为欠定系统，返回最小范数解\n');
        x = A \ b;
    end
    
    % 验证解的准确性
    residual = norm(A * x - b);
    fprintf('解的残差: %e\n', residual);
end

% 示例用法
function demo()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 1
    % x + 4y + 2z = 2
    % 3x + y + 5z = 3
    A1 = [2, 3, 1;
          1, 4, 2;
          3, 1, 5];
    b1 = [1; 2; 3];
    
    fprintf('示例1: 三元线性方程组\n');
    fprintf('系数矩阵A:\n');
    disp(A1);
    fprintf('常数向量b:\n');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解向量x:\n');
    disp(x1);
    
    % 示例2: 超定系统
    fprintf('\n示例2: 超定系统（最小二乘解）\n');
    A2 = [1, 1;
          2, 1;
          1, 2];
    b2 = [2; 3; 4];
    
    fprintf('系数矩阵A:\n');
    disp(A2);
    fprintf('常数向量b:\n');
    disp(b2);
    
    x2 = solve_linear_system(A2, b2);
    fprintf('解向量x:\n');
    disp(x2);
end