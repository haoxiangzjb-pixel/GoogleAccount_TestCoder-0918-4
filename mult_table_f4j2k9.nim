# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Выводим заголовок
  stdout.write("   |")
  for i in 1..size:
    stdout.write(" ")
    stdout.write($i)
    stdout.write(" ")
  echo ""
  
  # Выводим разделитель
  stdout.write("---|")
  for i in 1..size:
    stdout.write("---")
  echo ""
  
  # Выводим строки таблицы умножения
  for i in 1..size:
    stdout.write($i)
    if i < 10:
      stdout.write("  |")
    else:
      stdout.write(" |")
      
    for j in 1..size:
      let result = i * j
      stdout.write(" ")
      if result < 10:
        stdout.write(" ")
      stdout.write($result)
      stdout.write(" ")
    echo ""

# Пример использования процедуры
printMultiplicationTable(10)