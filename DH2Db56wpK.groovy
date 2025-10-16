// Замыкание для фильтрации элементов списка
def filterClosure = { list ->
    return list.findAll { it > 5 }
}

// Пример использования
def numbers = [1, 3, 5, 7, 9, 10, 12]
def filteredNumbers = filterClosure(numbers)
println "Original list: $numbers"
println "Filtered list (numbers > 5): $filteredNumbers"

// Возвращаем замыкание
return filterClosure