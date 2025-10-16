proc printMultiplicationTable() =
  ## Выводит таблицу умножения 10x10
  stdout.write "   "  # Отступ для заголовков столбцов
  for j in 1..10:
    stdout.write align($j, 4)
  stdout.write "\n"

  for i in 1..10:
    stdout.write align($i, 3)  # Заголовок строки
    for j in 1..10:
      stdout.write align($(i * j), 4)
    stdout.write "\n"

printMultiplicationTable()