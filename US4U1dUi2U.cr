# This is a simple Crystal program that demonstrates using shards
# It includes a popular shard called "colorize" to demonstrate usage

require "colorize"

# Define a simple class that uses the colorize shard
class ShardExample
  def self.run
    puts "Hello from Crystal with Shards!".colorize(:green)
    puts "This example shows how to use external packages (shards) in Crystal."
    
    # Example of using Crystal's standard library
    data = ["shard1", "shard2", "shard3"]
    data.each_with_index do |shard, index|
      puts "#{index + 1}. #{shard.colorize(:blue)}"
    end
    
    puts "\nShard management in Crystal is done through:"
    puts "- shard.yml file (similar to Gemfile in Ruby or package.json in Node)"
    puts "- Using 'shards install' command to install dependencies"
    puts "- Using 'shards update' to update dependencies"
  end
end

ShardExample.run