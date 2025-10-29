// Замыкание Groovy для фильтрации списка
def createFilter = { predicate ->
    return { list -> list.findAll(predicate) }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Создаем конкретный фильтр для четных чисел
def evenFilter = createFilter { it % 2 == 0 }
def evenNumbers = evenFilter(numbers)
println "Четные числа: ${evenNumbers}"

// Создаем фильтр для чисел больше 5
def greaterThanFiveFilter = createFilter { it > 5 }
def filteredNumbers = greaterThanFiveFilter(numbers)
println "Числа больше 5: ${filteredNumbers}"

def strings = ["apple", "banana", "cherry", "date", "elderberry"]

// Фильтр для строк длиной больше 5 символов
def longStringFilter = createFilter { it.length() > 5 }
def longStrings = longStringFilter(strings)
println "Строки длинее 5 символов: ${longStrings}"