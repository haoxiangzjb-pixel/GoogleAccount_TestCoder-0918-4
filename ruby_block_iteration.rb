# Ruby script demonstrating block iteration through an array
# Create an example array
arr = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Using each block to iterate and print elements
puts "Using each block:"
arr.each do |element|
  puts element
end

puts "\nUsing each block with index:"
arr.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing map block to transform elements:"
doubled = arr.map do |element|
  if element.is_a?(Numeric)
    element * 2
  else
    element
  end
end
puts doubled

puts "\nUsing select block to filter elements:"
numbers = arr.select do |element|
  element.is_a?(Numeric)
end
puts numbers