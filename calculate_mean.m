function result = calculate_mean(input_array)
% This function calculates the mean of an input array
% Input: input_array - numeric array
% Output: result - the mean value

    if isempty(input_array)
        result = NaN; % Return NaN for empty arrays
    else
        result = sum(input_array) / length(input_array);
    end
end