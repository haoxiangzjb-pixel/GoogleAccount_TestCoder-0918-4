#!/usr/bin/env ruby

# Generate a random filename with .rb extension
def generate_random_filename
  chars = ('a'..'z').to_a + ('A'..'Z').to_a + ('0'..'9').to_a
  filename = (0...10).map { chars.sample }.join
  "#{filename}.rb"
end

# Ruby code that uses blocks to iterate through an array
ruby_code = <<~CODE
  #!/usr/bin/env ruby

  # Create an example array
  array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

  puts "Using each block to iterate through array:"
  array.each do |element|
    puts element
  end

  puts "\\\\nUsing each_with_index block:"
  array.each_with_index do |element, index|
    puts "Index \#{index}: \#{element}"
  end

  puts "\\\\nUsing a block with select to filter even numbers:"
  even_numbers = array.select { |element| element.is_a?(Numeric) && element % 2 == 0 }
  puts "Even numbers: \#{even_numbers.inspect}"

  puts "\\\\nUsing map block to transform elements:"
  transformed = array.map do |element|
    if element.is_a?(String)
      element.upcase
    elsif element.is_a?(Numeric)
      element * 2
    else
      element
    end
  end
  puts "Transformed array: \#{transformed.inspect}"
CODE

# Generate random filename
random_filename = generate_random_filename

# Write the code to the randomly named file
File.write(random_filename, ruby_code)

puts "Ruby block iteration code saved to: #{random_filename}"