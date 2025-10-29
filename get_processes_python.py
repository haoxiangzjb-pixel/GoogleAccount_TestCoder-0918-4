import psutil
import csv
import random

# Получаем список процессов
processes = []
for proc in psutil.process_iter(['pid', 'name', 'username', 'status']):
    try:
        processes.append(proc.info)
    except (psutil.NoSuchProcess, psutil.AccessDenied):
        pass

# Генерируем случайное имя файла
random_file_name = f"processes_{random.randint(0, 9999)}.csv"

# Сохраняем список процессов в файл CSV
with open(random_file_name, mode='w', newline='', encoding='utf-8') as file:
    if processes:
        fieldnames = processes[0].keys()
        writer = csv.DictWriter(file, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(processes)

print(f"Список процессов сохранен в файл: {random_file_name}")