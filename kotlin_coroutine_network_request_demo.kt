import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    delay(1000) // 模拟网络延迟
    return """
        {
            "userId": 1,
            "id": 1,
            "title": "delectus aut autem",
            "completed": false,
            "timestamp": "${System.currentTimeMillis()}"
        }
    """.trimIndent()
}

// 使用协程发起网络请求并将结果保存到随机命名的.kt文件中
suspend fun main() {
    println("开始使用Kotlin协程发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val networkResponse = withTimeout(5000) { // 5秒超时
            withContext(Dispatchers.IO) {
                // 这里模拟网络请求，实际项目中会使用Ktor或OkHttp等库
                fetchNetworkData()
            }
        }
        
        println("网络请求完成，响应数据：")
        println(networkResponse)
        
        // 生成随机文件名
        val randomFileName = "response_${UUID.randomUUID()}.kt"
        val outputFile = File(randomFileName)
        
        // 将响应内容写入随机命名的.kt文件
        outputFile.writeText("// 网络响应数据保存于: ${java.util.Date()}\n")
        outputFile.appendText("// 模拟API响应\n\n")
        outputFile.appendText("val networkResponse = \"\"\"\n")
        outputFile.appendText(networkResponse)
        outputFile.appendText("\n\"\"\"")
        
        println("\n响应已保存到: $randomFileName")
        println("文件内容：")
        println(outputFile.readText())
        
    } catch (e: TimeoutCancellationException) {
        println("请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}