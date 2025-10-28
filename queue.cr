class Queue
  def initialize
    @items = [] of Object
  end

  def enqueue(item)
    @items << item
  end

  def dequeue
    if empty?
      raise "Queue is empty"
    else
      @items.shift
    end
  end

  def front
    @items.first
  end

  def rear
    @items.last
  end

  def empty?
    @items.empty?
  end

  def size
    @items.size
  end

  def clear
    @items.clear
  end

  def to_s
    @items.to_s
  end
end

# Example usage:
queue = Queue.new
queue.enqueue(1)
queue.enqueue(2)
queue.enqueue(3)
puts queue.to_s # => [1, 2, 3]
puts queue.dequeue # => 1
puts queue.to_s # => [2, 3]
puts queue.size # => 2