fun filterStringsByLength(strings: List<String>, minLength: Int): List<String> {
    return strings.filter { it.length >= minLength }
}

// Пример использования
fun main() {
    val inputList = listOf("hello", "hi", "kotlin", "programming", "fun")
    val filtered = filterStringsByLength(inputList, 4)
    println("Original: $inputList")
    println("Filtered (length >= 4): $filtered")
}