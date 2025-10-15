# Процедура для вывода таблицы умножения в Nim

proc printMultiplicationTable(size: int = 10) =
  ## Печатает таблицу умножения размером size x size
  # Печатаем заголовок
  stdout.write("    ")
  for j in 1..size:
    stdout.write(j)
    stdout.write(" ".repeat(4 - $(j).len))
  stdout.write("\n")
  
  # Печатаем разделитель
  stdout.write("    ")
  for j in 1..size:
    stdout.write("----")
  stdout.write("\n")
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write(i)
    stdout.write(" ".repeat(4 - $(i).len))
    for j in 1..size:
      let result = i * j
      stdout.write(result)
      stdout.write(" ".repeat(4 - $(result).len))
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)