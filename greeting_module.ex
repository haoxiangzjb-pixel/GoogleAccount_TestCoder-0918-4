defmodule GreetingModule do
  @doc """
  Функция приветствия, возвращает строку приветствия.
  """
  def greet(name \\ "World") do
    "Hello, #{name}!"
  end
end