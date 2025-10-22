function result = calculate_mean(data)
% This function calculates the mean of input data
% Input: data - array or matrix of numbers
% Output: result - mean value

    if isempty(data)
        result = 0; % Return 0 for empty input
    else
        result = sum(data(:)) / numel(data); % Calculate mean
    end
end