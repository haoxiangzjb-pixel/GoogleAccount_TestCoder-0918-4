fun filterStrings(list: List<String>): List<String> {
    return list.filter { it.startsWith("A") }
}

fun main() {
    val inputList = listOf("Apple", "Banana", "Avocado", "Cherry", "Apricot", "Blueberry")
    val filteredList = filterStrings(inputList)
    println(filteredList)
}