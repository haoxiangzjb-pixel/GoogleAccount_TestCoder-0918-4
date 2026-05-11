// Closure para manipular coleções em Groovy

// Closure que filtra elementos pares de uma lista
def filterEven = { collection ->
    collection.findAll { it % 2 == 0 }
}

// Closure que mapeia elementos multiplicando por 2
def mapDouble = { collection ->
    collection.collect { it * 2 }
}

// Closure que reduz uma lista somando todos os elementos
def sumAll = { collection ->
    collection.sum() ?: 0
}

// Closure combinada: filtra pares, duplica e soma
def processCollection = { collection ->
    def evenNumbers = filterEven(collection)
    def doubled = mapDouble(evenNumbers)
    def total = sumAll(doubled)
    return [
        original: collection,
        filtered: evenNumbers,
        doubled: doubled,
        sum: total
    ]
}

// Exemplo de uso
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def result = processCollection(numbers)

println "Coleção Original: ${result.original}"
println "Números Pares: ${result.filtered}"
println "Pares Duplicados: ${result.doubled}"
println "Soma Total: ${result.sum}"

// Demonstração adicional com outras operações
def words = ['Groovy', 'Closure', 'Collection', 'Manipulation']

// Closure para filtrar palavras por tamanho
def filterByLength = { collection, minLength ->
    collection.findAll { it.length() >= minLength }
}

// Closure para converter para maiúsculas
def toUpperCase = { collection ->
    collection.collect { it.toUpperCase() }
}

def longWords = filterByLength(words, 7)
def uppercased = toUpperCase(longWords)

println "\nPalavras originais: ${words}"
println "Palavras com 7+ caracteres: ${longWords}"
println "Em maiúsculas: ${uppercased}"
