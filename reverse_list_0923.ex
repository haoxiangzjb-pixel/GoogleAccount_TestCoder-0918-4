defmodule ListReverser do
  @doc """
  Reverses a list.
  """
  def reverse_list(list) do
    Enum.reverse(list)
  end

  # Alternative implementation using recursion
  def reverse_list_recursive([]), do: []
  def reverse_list_recursive([head | tail]) do
    reverse_list_recursive(tail) ++ [head]
  end
end

# Example usage:
# IO.inspect ListReverser.reverse_list([1, 2, 3, 4, 5])
# IO.inspect ListReverser.reverse_list_recursive([1, 2, 3, 4, 5])