// Script de Groovy para demostrar interpolación de cadenas
def nombre = 'Groovy'
def version = 3.0
def mensaje = "Hola, ${nombre} ${version}!"

// Generar un nombre de archivo aleatorio
def nombreAleatorio = UUID.randomUUID().toString() + '.txt'

// Guardar la cadena interpolada en el archivo
new File(nombreAleatorio).write(mensaje)

println "Cadena interpolada: ${mensaje}"
println "Archivo guardado: ${nombreAleatorio}"