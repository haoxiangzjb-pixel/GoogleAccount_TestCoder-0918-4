#!/usr/bin/env ruby

# 创建一个示例数组
arr = [1, 2, 3, 4, 5, "hello", "world", 3.14]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组:"
arr.each do |element|
  puts element
end

puts "\n使用另一种语法的块遍历数组:"
arr.each { |element| puts "元素: #{element}" }

# 创建另一个示例，使用map块处理数组
puts "\n使用map块处理数组，将数字元素翻倍:"
numbers = [1, 2, 3, 4, 5]
doubled = numbers.map { |num| num * 2 }
puts doubled.inspect

# 使用select块过滤数组
puts "\n使用select块过滤出数字元素:"
mixed_array = [1, "hello", 2, "world", 3.14, 5]
numbers_only = mixed_array.select { |element| element.is_a?(Numeric) }
puts numbers_only.inspect