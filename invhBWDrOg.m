function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);
%   % 结果: x = [1; 1]

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: A (系数矩阵) 和 b (常数向量)');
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
    
    % 检查矩阵的秩以确定解的存在性和唯一性
    rank_A = rank(A);
    augmented_matrix = [A, b];
    rank_aug = rank(augmented_matrix);
    
    if rank_A ~= rank_aug
        error('方程组无解，因为系数矩阵的秩不等于增广矩阵的秩');
    elseif rank_A < n
        warning('方程组有无穷多解，返回一个特解');
    end
    
    % 使用MATLAB内置函数求解线性方程组
    % 使用左除运算符 (\) 是求解线性方程组的标准方法
    x = A \ b;
    
    % 验证解的正确性（可选）
    residual = norm(A * x - b);
    if residual > 1e-10
        warning('解的残差较大: %f', residual);
    end
end

% 以下是一些测试示例
function test_examples()
    fprintf('测试示例 1: 二元线性方程组\n');
    A1 = [2, 1; 1, -1];
    b1 = [3; 0];
    x1 = solve_linear_system(A1, b1);
    fprintf('方程组:\n');
    fprintf('2x + y = 3\n');
    fprintf('x - y = 0\n');
    fprintf('解: x = %.2f, y = %.2f\n\n', x1(1), x1(2));
    
    fprintf('测试示例 2: 三元线性方程组\n');
    A2 = [1, 2, 3; 4, 5, 6; 7, 8, 10];
    b2 = [1; 2; 3];
    x2 = solve_linear_system(A2, b2);
    fprintf('解: x = [%.4f, %.4f, %.4f]\n', x2(1), x2(2), x2(3));
    fprintf('验证 A*x = b: [%.4f, %.4f, %.4f]\n\n', A2*x2(1:3));
    
    fprintf('测试示例 3: 奇异矩阵（无唯一解）\n');
    A3 = [1, 1; 2, 2];
    b3 = [1; 2];
    try
        x3 = solve_linear_system(A3, b3);
        fprintf('解: x = [%.4f, %.4f]\n', x3(1), x3(2));
    catch ME
        fprintf('捕获错误: %s\n\n', ME.message);
    end
end

% 如果直接运行此文件，则执行测试
if ~isdeployed
    test_examples();
end