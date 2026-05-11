// Closure para manipular coleções em Groovy

// Closure que filtra números pares de uma lista
def filtrarPares = { lista ->
    lista.findAll { it % 2 == 0 }
}

// Closure que dobra todos os valores de uma lista
def dobrarValores = { lista ->
    lista.collect { it * 2 }
}

// Closure que soma todos os elementos de uma lista
def somarElementos = { lista ->
    lista.sum() ?: 0
}

// Closure que processa uma coleção aplicando múltiplas operações
def processarColecao = { lista, filtro, transformacao ->
    lista.findAll(filtro).collect(transformacao)
}

// Closure que filtra palavras por comprimento mínimo
def filtrarPorComprimento = { lista, minimo ->
    lista.findAll { it.size() >= minimo }
}

// Closure que converte todos os elementos para maiúsculas (strings)
def paraMaiusculas = { lista ->
    lista.collect { it.toUpperCase() }
}

// Exemplos de uso
def numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def palavras = ["groovy", "closure", "colecao", "java", "script", "code"]

println "Números originais: ${numeros}"
println "Números pares: ${filtrarPares(numeros)}"
println "Números dobrados: ${dobrarValores(numeros)}"
println "Soma dos números: ${somarElementos(numeros)}"

println "\nPalavras originais: ${palavras}"
println "Palavras com 6+ letras: ${filtrarPorComprimento(palavras, 6)}"
println "Palavras em maiúsculas: ${paraMaiusculas(palavras)}"

// Usando a closure de processamento combinado
def paresDobrados = processarColecao(
    numeros,
    { it % 2 == 0 },      // filtro: apenas pares
    { it * 3 }            // transformação: multiplica por 3
)
println "\nPares multiplicados por 3: ${paresDobrados}"
