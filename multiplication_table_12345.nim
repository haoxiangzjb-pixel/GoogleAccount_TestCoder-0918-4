# Процедура для вывода таблицы умножения
proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n
  # Печатаем заголовок
  stdout.write("   |")
  for i in 1..n:
    stdout.write align($i, 4)
  echo ""
  
  # Печатаем разделитель
  stdout.write("---|")
  for i in 1..n:
    stdout.write "----"
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..n:
    stdout.write align($i, 3) & "|"
    for j in 1..n:
      stdout.write align($(i * j), 4)
    echo ""

# Пример использования
printMultiplicationTable(10)