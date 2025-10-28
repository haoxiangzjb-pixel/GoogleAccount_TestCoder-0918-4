#!/usr/bin/env ruby

# 创建一个示例数组
fruits = ['apple', 'banana', 'orange', 'grape', 'kiwi']

# 使用each块遍历数组并打印每个元素
puts "遍历数组元素："
fruits.each do |fruit|
  puts fruit
end

# 使用块遍历数组并打印元素及其索引位置
puts "\n带索引的数组元素："
fruits.each_with_index do |fruit, index|
  puts "#{index + 1}. #{fruit}"
end

# 使用select和块来过滤数组元素
puts "\n长度大于5的元素："
long_names = fruits.select { |fruit| fruit.length > 5 }
long_names.each { |fruit| puts fruit }