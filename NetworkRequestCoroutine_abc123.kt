import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

// 网络请求函数使用Kotlin协程
suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
    try {
        val connection = URL(url).openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000 // 5秒超时
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        if (responseCode == HttpURLConnection.HTTP_OK) {
            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            val response = StringBuilder()
            var line: String?
            
            while (reader.readLine().also { line = it } != null) {
                response.append(line)
            }
            reader.close()
            
            connection.disconnect()
            return@withContext response.toString()
        } else {
            throw Exception("HTTP request failed with response code: $responseCode")
        }
    } catch (e: Exception) {
        throw Exception("Network request failed: ${e.message}")
    }
}

fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val result = async {
            makeNetworkRequest("https://httpbin.org/get")
        }
        
        // 等待结果
        val response = result.await()
        println("网络请求成功！响应内容：")
        println(response)
        
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
    
    println("程序执行完成")
}