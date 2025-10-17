# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate both sum and mean
function array_stats(arr)
    s = calculate_sum(arr)
    m = calculate_mean(arr)
    return s, m
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Sample array: ", sample_array)

# Calculate sum
sum_result = calculate_sum(sample_array)
println("Sum of array: ", sum_result)

# Calculate mean
mean_result = calculate_mean(sample_array)
println("Mean of array: ", mean_result)

# Calculate both using array_stats function
sum_val, mean_val = array_stats(sample_array)
println("Using array_stats function - Sum: $(sum_val), Mean: $(mean_val)")

# Test with different array
test_array = [10.5, 20.3, 30.7, 40.1, 50.9]
println("\nTest array: ", test_array)
test_sum, test_mean = array_stats(test_array)
println("Test array sum: $(test_sum), mean: $(test_mean)")