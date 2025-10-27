import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络响应
        "{\n  \"status\": \"success\",\n  \"data\": {\n    \"message\": \"Hello from network request\",\n    \"timestamp\": \"${System.currentTimeMillis()}\"\n  }\n}"
    }
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 执行网络请求
    val response = performNetworkRequest()
    println("收到响应: $response")
    
    // 生成随机文件名
    val randomFileName = "request_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    // 将响应内容保存到随机命名的.kt文件中
    file.writeText("// 网络请求响应保存于: ${Date()}\nval networkResponse = \"\"\"$response\"\"\"")
    
    println("响应已保存到文件: $randomFileName")
}