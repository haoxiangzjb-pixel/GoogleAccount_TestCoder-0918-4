import kotlin.random.Random
import java.io.File

// 模拟网络请求的函数
fun performNetworkRequest(): String {
    // 模拟网络请求响应
    return "{\n  \"status\": \"success\",\n  \"data\": {\n    \"message\": \"Hello from network request\",\n    \"timestamp\": \"${System.currentTimeMillis()}\",\n    \"id\": ${Random.nextInt(1000, 9999)}\n  }\n}"
}

fun main() {
    println("发起网络请求...")
    
    // 执行网络请求
    val response = performNetworkRequest()
    println("收到响应: $response")
    
    // 生成随机文件名
    val randomFileName = "request_${System.currentTimeMillis()}_${Random.nextInt(1000, 9999)}.kt"
    val file = File(randomFileName)
    
    // 将响应内容保存到随机命名的.kt文件中
    file.writeText("""// 网络请求响应保存于: ${java.util.Date()}
val networkResponse = \"\"\"$response\"\"\"

// 生成的随机文件名: $randomFileName
""")
    
    println("响应已保存到文件: $randomFileName")
    
    // 验证文件是否创建成功
    if (file.exists()) {
        println("文件创建成功！文件大小: ${file.length()} 字节")
    } else {
        println("文件创建失败！")
    }
}