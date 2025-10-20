import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 网络请求模拟函数
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络请求
        println("发起网络请求...")
        delay(1000) // 模拟网络延迟
        "网络请求成功: ${Date()}"
    }
}

// 保存到随机命名的.kt文件
fun saveToRandomFile(content: String) {
    val randomName = "RandomFile_${UUID.randomUUID()}.kt"
    val file = File("/workspace/$randomName")
    file.writeText(content)
    println("内容已保存到文件: $randomName")
}

// 主函数
fun main() = runBlocking {
    println("开始协程网络请求示例...")
    
    // 发起网络请求
    val result = fetchNetworkData()
    println("收到响应: $result")
    
    // 准备要保存的代码内容
    val codeContent = """
        // 随机生成的网络请求代码文件
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println("从随机文件获取网络数据: \${getNetworkResult()}")
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    saveToRandomFile(codeContent)
    
    println("完成协程网络请求和文件保存操作!")
}