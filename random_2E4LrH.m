function result = calculate_mean(data)
% This function calculates the mean value of input data
% Input: data - array or matrix of numbers
% Output: result - mean value

if isempty(data)
    error('Input data is empty');
end

result = mean(data);
end