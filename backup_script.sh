#!/bin/bash

# Скрипт для создания резервной копии файла со случайным именем

# Проверка наличия аргумента
if [ $# -eq 0 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

SOURCE_FILE="$1"

# Проверка существования исходного файла
if [ ! -f "$SOURCE_FILE" ]; then
    echo "Ошибка: Файл '$SOURCE_FILE' не найден."
    exit 1
fi

# Генерация случайного имени для резервной копии
RANDOM_SUFFIX=$(openssl rand -hex 8)
BACKUP_FILE="${SOURCE_FILE}.backup.${RANDOM_SUFFIX}"

# Создание резервной копии
cp "$SOURCE_FILE" "$BACKUP_FILE"

if [ $? -eq 0 ]; then
    echo "Резервная копия создана: $BACKUP_FILE"
else
    echo "Ошибка при создании резервной копии."
    exit 1
fi
