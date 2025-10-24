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