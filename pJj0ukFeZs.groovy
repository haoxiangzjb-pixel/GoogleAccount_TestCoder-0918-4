#!/usr/bin/env groovy

// Замыкание для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования замыкания
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
def greaterThanFive = filterClosure(numbers) { it > 5 }

println "Оригинальный список: $numbers"
println "Четные числа: $evenNumbers"
println "Числа больше 5: $greaterThanFive"

// Альтернативное определение замыкания для фильтрации четных чисел
def evenFilter = { it % 2 == 0 }
def filteredByClosure = numbers.findAll(evenFilter)
println "Фильтрация с использованием отдельного замыкания: $filteredByClosure"