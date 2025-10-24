#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组元素："
array.each do |element|
  puts element
end

# 另一种使用块的方式
puts "\n使用块参数的另一种方法："
array.each { |element| puts "元素: #{element}" }

# 使用map块转换数组元素
puts "\n使用map块转换数组："
squared_numbers = [1, 2, 3, 4].map { |x| x * x }
puts squared_numbers

# 使用select块过滤数组元素
puts "\n使用select块过滤数组："
even_numbers = [1, 2, 3, 4, 5, 6].select { |x| x.even? }
puts even_numbers