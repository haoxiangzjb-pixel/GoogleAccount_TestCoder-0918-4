defmodule GreetingModule do
  @doc """
  Generates a greeting message
  """
  def greet(name) do
    "Hello, #{name}! Welcome to Elixir!"
  end

  @doc """
  Generates a simple greeting
  """
  def greet do
    "Hello! Welcome to Elixir!"
  end
end