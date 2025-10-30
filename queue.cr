# A simple Crystal class for managing a queue
class CrystalQueue
  property queue : Array(String | Int32 | Float64 | Bool)

  def initialize
    @queue = [] of String | Int32 | Float64 | Bool
  end

  # Add an element to the back of the queue
  def enqueue(element : String | Int32 | Float64 | Bool)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the front element without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Get the size of the queue
  def size
    @queue.size
  end

  # Display the queue contents
  def display
    puts @queue
  end
end

# Example usage:
# queue = CrystalQueue.new
# queue.enqueue("first")
# queue.enqueue("second")
# queue.enqueue(3)
# queue.display # => ["first", "second", 3]
# puts queue.dequeue # => "first"
# puts queue.size # => 2