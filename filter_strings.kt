/**
 * Filters a list of strings based on a given predicate
 * @param strings The list of strings to filter
 * @param predicate The condition to apply for filtering
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage
fun main() {
    val stringList = listOf("apple", "banana", "cherry", "apricot", "blueberry", "avocado")
    
    // Filter strings that start with 'a'
    val filteredByA = filterStrings(stringList) { it.startsWith('a') }
    println("Strings starting with 'a': $filteredByA")
    
    // Filter strings with length greater than 6
    val filteredByLength = filterStrings(stringList) { it.length > 6 }
    println("Strings with length > 6: $filteredByLength")
    
    // Filter strings containing 'e'
    val filteredByE = filterStrings(stringList) { it.contains('e') }
    println("Strings containing 'e': $filteredByE")
}