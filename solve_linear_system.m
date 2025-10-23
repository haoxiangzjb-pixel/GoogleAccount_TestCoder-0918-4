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
    if m ~= n
        warning('系数矩阵不是方阵，可能没有唯一解');
    end
    
    % 检查矩阵是否奇异
    if rcond(A) < eps
        warning('矩阵接近奇异，解可能不准确');
        % 使用伪逆求解
        x = pinv(A) * b;
    else
        % 使用左除求解（MATLAB推荐方法）
        x = A \ b;
    end
    
    % 验证解的正确性
    residual = norm(A * x - b);
    fprintf('解的残差范数: %.2e\n', residual);
end