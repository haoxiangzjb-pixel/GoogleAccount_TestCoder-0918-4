# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional array operations
array_length = length(arr)
println("Length of array: ", array_length)

array_maximum = maximum(arr)
println("Maximum value in array: ", array_maximum)

array_minimum = minimum(arr)
println("Minimum value in array: ", array_minimum)

# Calculate the product of all elements
array_product = prod(arr)
println("Product of array elements: ", array_product)

# Square each element in the array
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Calculate mean of squared array
mean_squared = mean(squared_arr)
println("Mean of squared array: ", mean_squared)

# Using a different array to demonstrate more operations
arr2 = [2.5, 3.7, 1.2, 8.9, 5.1]

println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))
println("Standard deviation of second array: ", std(arr2))