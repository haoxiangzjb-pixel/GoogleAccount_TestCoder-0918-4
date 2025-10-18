# Julia script for basic array operations

using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate mean
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value in array: ", array_max)

array_min = minimum(arr)
println("Minimum value in array: ", array_min)

# Using a different array
random_arr = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
println("\nRandom array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))