// A simple example of making a network request using Kotlin coroutines
// This example uses a mock network call simulation

class NetworkRequestExample {
    fun fetchData(): String {
        // Simulate a network request delay
        Thread.sleep(2000)
        return "Data fetched from network"
    }

    fun saveToFile(data: String): String {
        val fileName = "output_${java.util.UUID.randomUUID()}.kt"
        val file = java.io.File(fileName)
        file.writeText(data)
        return fileName
    }
}

fun main() {
    val example = NetworkRequestExample()
    val data = example.fetchData()
    val fileName = example.saveToFile(data)
    println("Data saved to $fileName")
}