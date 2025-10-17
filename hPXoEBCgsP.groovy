// Groovy closure for filtering a list
// Randomly generated at $(date)

def filterByCondition = { list, condition ->
    list.findAll(condition)
}

// Test with numbers
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println "Original: ${numbers}"
println "Even numbers: ${filterByCondition(numbers) { it % 2 == 0 }}"
println "Squares greater than 10: ${filterByCondition(numbers) { it * it > 10 }}"

// Test with strings
def names = ["Alice", "Bob", "Charlie", "David", "Eve"]
println "Names: ${names}"
println "Names with 5+ chars: ${filterByCondition(names) { it.size() > 4 }}"
println "Names starting with 'C' or later: ${filterByCondition(names) { it.charAt(0) >= 'C' }}"
