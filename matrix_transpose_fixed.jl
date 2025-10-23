# Matrix creation and transpose example

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)
println("Transposed matrix:")
display(transposed_matrix)
println()

# Generate a random filename
random_name = tempname(cleanup=false) * ".jl"
println("Saving to file: ", random_name)

# Write the matrix creation and transpose code to the file
open(random_name, "w") do file
    write(file, "# Matrix creation and transpose example\n\n")
    write(file, "# Original matrix:\n")
    write(file, "matrix = [1 2 3; 4 5 6; 7 8 9]\n\n")
    write(file, "println(\"Original matrix:\\n\")\n")
    write(file, "display(matrix)\n")
    write(file, "println()\n\n")
    write(file, "# Transposed matrix:\n")
    write(file, "transposed_matrix = transpose(matrix)\n")
    write(file, "println(\"Transposed matrix:\\n\")\n")
    write(file, "display(transposed_matrix)\n")
    write(file, "println()\n\n")
end

println("File saved successfully!")