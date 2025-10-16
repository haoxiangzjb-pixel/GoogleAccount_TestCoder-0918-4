#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

puts "Using each block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "Index \#{index}: \#{element}"
end

puts "\nUsing a block with select to filter even numbers:"
even_numbers = array.select { |element| element.is_a?(Numeric) && element % 2 == 0 }
puts "Even numbers: \#{even_numbers}"

puts "\nUsing map block to transform elements:"
transformed = array.map { |element| element.is_a?(String) ? element.upcase : element * 2 if element.is_a?(Numeric) }
puts "Transformed array: \#{transformed.compact}"
