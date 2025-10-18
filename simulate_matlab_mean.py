import random
import string
import os

# Define the MATLAB function as a string
matlab_function = '''function result = calculate_mean(data)
% CALCULATE_MEAN computes the mean of the input data
% Input: data - a vector or matrix of numeric values
% Output: result - the mean value

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    result = sum(data(:)) / numel(data);
end
'''

# Generate a random filename for the MATLAB function
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"random_mean_func_{random_string}.m"

# Write the original function to a file
with open("calculate_mean.m", "w") as f:
    f.write(matlab_function)

print("Original function saved to: calculate_mean.m")

# Generate random filename and save the function
random_filename = generate_random_filename()
with open(random_filename, "w") as f:
    f.write(matlab_function)

print(f"Function also saved to random filename: {random_filename}")

# Verify both files exist
print("\nFiles in directory:")
for file in os.listdir('.'):
    if file.endswith('.m'):
        print(f"  - {file}")