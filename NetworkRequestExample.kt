import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun fetchNetworkData(url: String): String {
    delay(1000) // 模拟网络延迟
    return "Response from $url at ${Date()}"
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val randomName = StringBuilder()
    for (i in 1..10) {
        randomName.append(('a'..'z').random())
    }
    return "${randomName}_$random.$extension"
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
        fetchNetworkData("https://api.example.com/data") 
    }
    
    // 等待响应
    val result = response.await()
    println("收到响应: $result")
    
    // 保存到随机命名的.kt文件
    val fileName = saveToFile(
        """
        // 网络请求结果保存
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println(getNetworkResult())
        }
        """.trimIndent()
    )
    
    println("已保存到随机命名的文件: $fileName")
}