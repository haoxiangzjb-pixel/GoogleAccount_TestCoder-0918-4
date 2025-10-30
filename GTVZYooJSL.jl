# Julia script for basic array operations

# Function to calculate sum of array elements
function array_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function array_mean(arr)
    return mean(arr)
end

# Function to calculate maximum value in array
function array_max(arr)
    return maximum(arr)
end

# Function to calculate minimum value in array
function array_min(arr)
    return minimum(arr)
end

# Function to calculate standard deviation of array
function array_std(arr)
    return std(arr)
end

# Import Statistics module for mean and std functions
using Statistics

# Example usage
println("Basic Array Operations in Julia")
println("="^30)

# Create a sample array
sample_array = [1, 5, 3, 9, 2, 8, 4, 7, 6]

println("Sample array: ", sample_array)
println("Sum: ", array_sum(sample_array))
println("Mean: ", array_mean(sample_array))
println("Max: ", array_max(sample_array))
println("Min: ", array_min(sample_array))
println("Standard deviation: ", round(array_std(sample_array), digits=2))

# Test with another array
test_array = [10, 20, 30, 40, 50]
println("\nTest array: ", test_array)
println("Sum: ", array_sum(test_array))
println("Mean: ", array_mean(test_array))
println("Max: ", array_max(test_array))
println("Min: ", array_min(test_array))
println("Standard deviation: ", round(array_std(test_array), digits=2))