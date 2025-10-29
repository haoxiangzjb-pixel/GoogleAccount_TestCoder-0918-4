# Crystal class for managing a queue
class CrystalQueue
  @queue : Array(Int32 | String | Nil)

  def initialize
    @queue = [] of Int32 | String | Nil
  end

  # Add an element to the back of the queue
  def enqueue(element)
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
  def front
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue[0]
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
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue("hello")
# puts queue.dequeue # => 1
# puts queue.size    # => 2