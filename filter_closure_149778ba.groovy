// Замыкание Groovy для фильтрации списка
def filterClosure = { List list, Closure condition ->
    list.findAll(condition)
}

// Пример использования:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Фильтрация четных чисел
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

// Фильтрация чисел больше 5
def greaterThanFive = filterClosure(numbers) { it > 5 }
println "Числа больше 5: ${greaterThanFive}"

// Фильтрация нечетных чисел
def oddNumbers = filterClosure(numbers) { it % 2 != 0 }
println "Нечетные числа: ${oddNumbers}"
