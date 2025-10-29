defmodule GreetingModule do
  @doc """
  Функция приветствия, возвращает приветственное сообщение
  """
  def greet(name) do
    "Привет, #{name}!"
  end

  @doc """
  Функция приветствия без параметров
  """
  def greet do
    "Привет, мир!"
  end
end