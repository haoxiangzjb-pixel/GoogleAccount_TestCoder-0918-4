# Метод для вычисления факториала числа
def factorial(n)
  return 1 if n == 0 || n == 1
  (2..n).reduce(1, :*)
end

# Пример использования:
# puts factorial(5)  # => 120
