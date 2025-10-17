import kotlin.random.Random

// 模拟网络请求函数
suspend fun performNetworkRequest(): String {
    // 模拟网络延迟
    kotlinx.coroutines.delay(1000)
    
    // 模拟网络响应数据
    val responses = listOf(
        "Response from API: {\"status\": \"success\", \"data\": \"example data\"}",
        "Response from API: {\"status\": \"success\", \"data\": \"another example\"}",
        "Response from API: {\"status\": \"success\", \"data\": \"more example data\"}"
    )
    
    return responses[Random.nextInt(responses.size)]
}

// 将内容保存到随机命名的.kt文件中
fun saveToRandomKtFile(content: String): String {
    val randomFileName = "Response_${System.currentTimeMillis()}_${(Math.random() * 1000).toInt()}.kt"
    val file = java.io.File(randomFileName)
    file.writeText(content)
    println("保存到文件: $randomFileName")
    return randomFileName
}

fun main() = kotlinx.coroutines.runBlocking {
    println("开始发起网络请求...")
    
    try {
        val response = performNetworkRequest()
        println("收到响应: $response")
        
        // 将响应保存到随机命名的.kt文件
        val fileName = saveToRandomKtFile(response)
        println("响应已保存到文件: $fileName")
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    }
}