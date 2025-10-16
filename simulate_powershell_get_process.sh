#!/bin/bash

# Генерация случайного имени файла с расширением .txt
random_filename=$(mktemp --suffix=.txt)

# Получение списка процессов с помощью команды ps (аналог Get-Process в PowerShell)
ps aux > "$random_filename"

echo "Список процессов сохранен в файл: $random_filename"