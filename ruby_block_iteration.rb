#!/usr/bin/env ruby

# 定义一个数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组并打印每个元素："
array.each do |element|
  puts element
end

# 使用另一种语法遍历数组
puts "\n使用大括号语法遍历数组："
array.each { |element| puts "元素: #{element}" }

# 使用索引和元素的遍历
puts "\n使用索引和元素遍历："
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end