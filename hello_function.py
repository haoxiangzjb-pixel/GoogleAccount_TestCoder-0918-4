import random
import string

def say_hello():
    """Функция, которая выводит 'Привет, мир!'"""
    print('Привет, мир!')

# Генерация случайного имени файла
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Запись функции в файл со случайным именем
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as f:
    f.write("def say_hello():\n    \"\"\"Функция, которая выводит 'Привет, мир!'\"\"\"\n    print('Привет, мир!')\n")

# Вывод случайного имени файла для информации
print(f"Функция сохранена в файл: {random_filename}")

# Вызов функции для демонстрации
say_hello()