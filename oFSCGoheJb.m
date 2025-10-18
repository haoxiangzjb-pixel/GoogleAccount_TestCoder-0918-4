function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves a linear system of equations Ax = b
% 
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
%
% Output:
%   x - solution vector (n x 1)
%
% Example:
%   A = [2 1; 1 -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);

    % Check if A is square
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    % Check if dimensions match
    if length(b) ~= n
        error('Dimensions of A and b must match');
    end
    
    % Check if the system is solvable
    det_A = det(A);
    if abs(det_A) < eps
        warning('Matrix A is singular or nearly singular');
    end
    
    % Solve the system
    x = A \ b;
end