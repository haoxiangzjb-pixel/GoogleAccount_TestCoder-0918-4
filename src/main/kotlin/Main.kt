import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

@OptIn(DelicateCoroutinesApi::class)
suspend fun main() {
    // 创建HTTP客户端
    val client = HttpClient(CIO) {
        engine {
            requestTimeout = 5000
        }
    }

    try {
        // 发起网络请求
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin Coroutine App")
        }

        val responseBody = response.bodyAsText()
        println("Response received: ${response.status}")

        // 生成随机文件名
        val randomFileName = "response_${UUID.randomUUID()}.kt"
        val outputFile = File(randomFileName)

        // 将响应内容写入随机命名的.kt文件
        outputFile.writeText("// Network response saved at: ${Date()}\n")
        outputFile.appendText("// URL: https://httpbin.org/get\n\n")
        outputFile.appendText("val networkResponse = \"\"\"\n")
        outputFile.appendText(responseBody)
        outputFile.appendText("\"\"\"")

        println("Response saved to: $randomFileName")
        
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}