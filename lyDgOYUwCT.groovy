/* Groovy closure for filtering a list */

def filterEven = { list ->
    list.findAll { it % 2 == 0 }
}

def filterOdd = { list ->
    list.findAll { it % 2 != 0 }
}

def filterByCondition = { list, condition ->
    list.findAll(condition)
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println "Original: ${numbers}"
println "Even numbers: ${filterEven(numbers)}"
println "Odd numbers: ${filterOdd(numbers)}"
println "Numbers > 5: ${filterByCondition(numbers) { it > 5 }}"