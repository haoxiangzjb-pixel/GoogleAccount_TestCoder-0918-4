# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate mean
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Operations on a different array
random_arr = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
println("\nRandom array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Using a function to demonstrate reusability
function calculate_sum_and_mean(input_array)
    s = sum(input_array)
    m = mean(input_array)
    return s, m
end

# Test the function
test_array = [2.5, 3.7, 1.2, 8.9, 5.1]
sum_val, mean_val = calculate_sum_and_mean(test_array)
println("\nTest array: ", test_array)
println("Sum: ", sum_val)
println("Mean: ", mean_val)