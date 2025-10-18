% Script to demonstrate the calculate_mean function
% and save the function with a random filename

% Define some sample data
data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

% Calculate the mean using our function
mean_value = calculate_mean(data);

% Display the result
fprintf('The mean of the data is: %.2f\n', mean_value);

% Generate a random filename
random_name = ['random_mean_func_' num2str(randi(9999)) '.m'];

% Copy the function file to the random name
copyfile('calculate_mean.m', random_name);

fprintf('Function saved to random filename: %s\n', random_name);