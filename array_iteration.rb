#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组元素："
array.each do |element|
  puts element
end

# 另一种方式，使用块参数打印带索引的元素
puts "\n带索引的数组元素："
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end