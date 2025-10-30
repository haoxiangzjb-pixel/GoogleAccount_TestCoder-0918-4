# Basic Array Operations in Julia

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function calculate_min(arr)
    return minimum(arr)
end

function calculate_max(arr)
    return maximum(arr)
end

function calculate_std(arr)
    return std(arr)
end

# Example usage
println("Basic Array Operations in Julia")
println("="^35)

# Create a sample array
sample_array = [10, 5, 8, 20, 15, 3, 12, 18, 7, 14]
println("Sample array: ", sample_array)

# Calculate and display results
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Minimum: ", calculate_min(sample_array))
println("Maximum: ", calculate_max(sample_array))

# Calculate standard deviation (import Statistics package first)
using Statistics
println("Standard Deviation: ", calculate_std(sample_array))

# Additional array operations
println("\nAdditional operations:")
println("Length of array: ", length(sample_array))
println("Sorted array: ", sort(sample_array))
println("Reversed array: ", reverse(sample_array))

# Create another example with different data
println("\n" * "="^35)
println("Another example with floating point numbers:")
float_array = [1.5, 2.7, 3.9, 4.1, 5.3, 6.8]
println("Float array: ", float_array)
println("Sum: ", calculate_sum(float_array))
println("Mean: ", calculate_mean(float_array))