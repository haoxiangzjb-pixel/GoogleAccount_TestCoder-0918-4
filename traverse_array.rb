#!/usr/bin/env ruby

# 定义一个数组
array = [1, 2, 3, 4, 5, "hello", "world", 3.14]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组:"
array.each do |element|
  puts element
end

puts "\n使用each_with_index块遍历数组，并显示索引:"
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end

# 另一种使用块的方式 - map（虽然这里我们只是打印，不返回新数组）
puts "\n使用map块遍历数组:"
array.map { |element| puts "元素: #{element}" }