import random
import string

class Crystal:
    """
    Класс Crystal для управления очередью
    """
    def __init__(self):
        """Инициализация пустой очереди"""
        self.queue = []
    
    def enqueue(self, item):
        """Добавить элемент в конец очереди"""
        self.queue.append(item)
    
    def dequeue(self):
        """Удалить и вернуть элемент из начала очереди"""
        if self.is_empty():
            raise IndexError("Очередь пуста")
        return self.queue.pop(0)
    
    def is_empty(self):
        """Проверить, пуста ли очередь"""
        return len(self.queue) == 0
    
    def size(self):
        """Вернуть размер очереди"""
        return len(self.queue)
    
    def peek(self):
        """Просмотреть первый элемент без удаления"""
        if self.is_empty():
            raise IndexError("Очередь пуста")
        return self.queue[0]
    
    def __str__(self):
        """Строковое представление очереди"""
        return f"Crystal(queue={self.queue})"


# Генерация случайного имени файла
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Сохраняем класс в файл со случайным именем
with open(f'/workspace/{random_filename}', 'w') as f:
    # Получаем текст текущего файла
    import inspect
    f.write(inspect.getsource(Crystal))
    f.write('\n\n# Класс Crystal для управления очередью\n')

print(f"Класс Crystal сохранен в файл: {random_filename}")