// Groovy closure for filtering a list with more examples
def createFilter = { condition ->
    return { list -> list.findAll(condition) }
}

// More concise version of the filter closure
def filterList = { list, predicate -> list.findAll(predicate) }

// Example with different types of filters
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30]

// Filter even numbers
def evens = filterList(numbers) { it % 2 == 0 }
println "Even numbers: $evens"

// Filter numbers greater than 7
def greaterThanSeven = filterList(numbers) { it > 7 }
println "Numbers greater than 7: $greaterThanSeven"

// Filter numbers divisible by 3
def divisibleByThree = filterList(numbers) { it % 3 == 0 }
println "Numbers divisible by 3: $divisibleByThree"

// String filtering example
def fruits = ["apple", "apricot", "banana", "blueberry", "cherry", "grape"]
def aFruits = filterList(fruits) { it.startsWith("a") }
println "Fruits starting with 'a': $aFruits"

def longFruits = filterList(fruits) { it.length() > 6 }
println "Fruits with name length > 6: $longFruits"