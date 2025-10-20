import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import kotlinx.coroutines.*
import java.io.File
import java.util.*

val client = HttpClient(CIO) {
    engine {
        requestTimeout = 5000
    }
}

// 使用协程发起网络请求
suspend fun performNetworkRequest(url: String): String {
    return try {
        val response: HttpResponse = client.get(url)
        "Status: ${response.status}, Body: ${response.bodyAsText().take(100)}..." // 只取前100个字符
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val randomName = StringBuilder()
    for (i in 1..10) {
        randomName.append(('a'..'z').random())
    }
    val randomNum = random.nextInt(10000)
    return "${randomName}_$randomNum.$extension"
}

// 保存内容到随机命名的文件
fun saveToFile(content: String, extension: String = "kt"): String {
    val fileName = generateRandomFileName(extension)
    val file = File(fileName)
    file.writeText(content)
    return fileName
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 发起网络请求
    val response = async { 
        performNetworkRequest("https://httpbin.org/get") 
    }
    
    // 等待响应
    val result = response.await()
    println("收到响应: $result")
    
    // 创建要保存的代码内容
    val codeContent = """
        // 网络请求结果保存
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println("网络请求结果: ${'$'}{getNetworkResult()}")
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    val fileName = saveToFile(codeContent)
    
    println("已保存到随机命名的文件: $fileName")
    
    // 关闭HTTP客户端
    client.close()
}