defmodule ListUtils do
  @moduledoc """
  Provides utility functions for list operations.
  """

  @doc """
  Reverses a given list.

  ## Examples

      iex> ListUtils.reverse_list([1, 2, 3])
      [3, 2, 1]

      iex> ListUtils.reverse_list([])
      []

      iex> ListUtils.reverse_list([:a, :b, :c])
      [:c, :b, :a]

  """
  def reverse_list(list) do
    Enum.reverse(list)
  end
end
