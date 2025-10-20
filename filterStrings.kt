/**
 * Функция, которая фильтрует список строк по заданному предикату
 * @param strings Список строк для фильтрации
 * @param predicate Функция-предикат для определения, какие строки оставить
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter { predicate(it) }
}

// Пример использования
fun main() {
    val originalList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Фильтр: строки, длина которых больше 5
    val filteredByLength = filterStrings(originalList) { it.length > 5 }
    println("Строки с длиной > 5: $filteredByLength")
    
    // Фильтр: строки, начинающиеся с буквы 'a'
    val filteredByStart = filterStrings(originalList) { it.startsWith('a') }
    println("Строки, начинающиеся с 'a': $filteredByStart")
    
    // Фильтр: строки, содержащие букву 'e'
    val filteredByContains = filterStrings(originalList) { it.contains('e') }
    println("Строки, содержащие 'e': $filteredByContains")
}