#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

puts "Original array: #{array}"

puts "\nUsing .each block to iterate through elements:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .each_with_index block to iterate with index:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing .map to transform elements in block:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num ** 2 }
puts "Squared numbers from array: #{squared_numbers}"

puts "\nUsing custom block with .each:"
array.each { |element| puts "Processing: #{element}" }