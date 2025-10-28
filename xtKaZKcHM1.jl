# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 也可以使用 ' 来进行转置 (Julia中的转置操作符)
transposed_matrix_alt = matrix'

println("\n使用 ' 操作符转置的矩阵:")
println(transposed_matrix_alt)

# 创建一个非方阵示例
rectangular_matrix = [1 2 3 4; 5 6 7 8]

println("\n原始矩形矩阵:")
println(rectangular_matrix)

println("\n矩形矩阵的转置:")
println(transpose(rectangular_matrix))