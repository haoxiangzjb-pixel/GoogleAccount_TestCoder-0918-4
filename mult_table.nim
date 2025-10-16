# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Вывод заголовка таблицы
  stdout.write("    ")
  for j in 1..size:
    stdout.write(j, "\t")
  echo()
  
  # Разделитель
  stdout.write("    ")
  for j in 1..size:
    stdout.write("---\t")
  echo()
  
  # Вывод строк таблицы
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write(i * j, "\t")
    echo()

# Пример использования
printMultiplicationTable(10)