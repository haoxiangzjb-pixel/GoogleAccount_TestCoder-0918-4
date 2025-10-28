import json
import random
import string

# Определяем класс для хранения информации о точке
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point(x: {self.x}, y: {self.y})"
    
    def to_dict(self):
        return {"x": self.x, "y": self.y}

# Создаем экземпляр точки
point = Point(3.5, 7.2)
print(point)

# Генерируем случайное имя файла
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=15))
random_extension = ''.join(random.choices(string.ascii_lowercase + string.digits, k=3))
file_name = f"{random_name}.{random_extension}"

print(f"Сохраняем точку в файл: {file_name}")

# Сохраняем информацию о точке в файл
with open(file_name, 'w') as file:
    json.dump(point.to_dict(), file)

print(f"Точка успешно сохранена в файл {file_name}")