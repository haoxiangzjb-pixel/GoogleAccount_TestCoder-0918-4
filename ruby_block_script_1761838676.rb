# Ruby script to iterate through array using blocks

# Create an array of elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to print elements:"
array.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "#{index + 1}: #{element}"
end

# Using map to transform elements
puts "\nUsing map block to transform elements:"
uppercase_array = array.map do |element|
  element.upcase
end
puts uppercase_array

