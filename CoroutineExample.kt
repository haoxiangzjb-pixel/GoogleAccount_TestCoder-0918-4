import kotlin.concurrent.thread
import kotlin.random.Random

// 模拟网络请求函数
fun performNetworkRequest(completion: (String) -> Unit) {
    thread {
        println("正在发起网络请求...")
        Thread.sleep(1000) // 模拟网络延迟
        val result = "网络请求完成: ${System.currentTimeMillis()}"
        completion(result)
    }
}

// 保存到随机命名的.kt文件
fun saveResultToRandomFile(content: String) {
    val fileName = "NetworkResult_${Random.nextInt(10000)}.kt"
    val file = java.io.File("/workspace/$fileName")
    file.writeText(content)
    println("结果已保存到: $fileName")
}

fun main() {
    println("开始模拟协程网络请求...")
    
    // 执行网络请求
    performNetworkRequest { result ->
        println("收到响应: $result")
        
        // 生成要保存的代码内容
        val codeToSave = """
            // 网络请求结果
            fun getNetworkResult(): String {
                return "$result"
            }
            
            fun main() {
                println("网络请求结果: \${getNetworkResult()}")
            }
        """.trimIndent()
        
        // 保存到随机命名的文件
        saveResultToRandomFile(codeToSave)
        
        println("操作完成！")
    }
    
    // 等待一段时间以确保异步操作完成
    Thread.sleep(2000)
}