import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.OutputStream
import java.net.HttpURLConnection
import java.net.URL
import javax.net.ssl.HttpsURLConnection

/**
 * 使用Kotlin协程进行网络请求的高级示例
 */
class AdvancedNetworkRequests {
    
    /**
     * 使用原生URLConnection进行GET请求
     */
    suspend fun performGetRequest(urlString: String): String = withContext(Dispatchers.IO) {
        var connection: HttpURLConnection? = null
        try {
            val url = URL(urlString)
            connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.connectTimeout = 5000
            connection.readTimeout = 5000
            
            val responseCode = connection.responseCode
            if (responseCode == HttpsURLConnection.HTTP_OK) {
                val inputStream = connection.inputStream
                val reader = BufferedReader(InputStreamReader(inputStream))
                val response = StringBuilder()
                var line: String?
                
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
                reader.close()
                response.toString()
            } else {
                "Error: HTTP $responseCode"
            }
        } catch (e: Exception) {
            "Error: ${e.message}"
        } finally {
            connection?.disconnect()
        }
    }
    
    /**
     * 使用原生URLConnection进行POST请求
     */
    suspend fun performPostRequest(urlString: String, jsonData: String): String = withContext(Dispatchers.IO) {
        var connection: HttpURLConnection? = null
        try {
            val url = URL(urlString)
            connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "POST"
            connection.setRequestProperty("Content-Type", "application/json; utf-8")
            connection.setRequestProperty("Accept", "application/json")
            connection.doOutput = true
            
            val outputStream: OutputStream = connection.outputStream
            outputStream.write(jsonData.toByteArray())
            outputStream.flush()
            outputStream.close()
            
            val responseCode = connection.responseCode
            if (responseCode == HttpsURLConnection.HTTP_OK) {
                val inputStream = connection.inputStream
                val reader = BufferedReader(InputStreamReader(inputStream))
                val response = StringBuilder()
                var line: String?
                
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
                reader.close()
                response.toString()
            } else {
                "Error: HTTP $responseCode"
            }
        } catch (e: Exception) {
            "Error: ${e.message}"
        } finally {
            connection?.disconnect()
        }
    }
    
    /**
     * 使用协程进行批量请求
     */
    suspend fun performBatchRequests(urls: List<String>): List<String> {
        val deferredList = urls.map { url ->
            async { performGetRequest(url) }
        }
        
        return deferredList.awaitAll()
    }
    
    /**
     * 带有重试机制的网络请求
     */
    suspend fun performRequestWithRetry(url: String, maxRetries: Int = 3): String {
        var lastError: String = ""
        
        for (attempt in 1..maxRetries) {
            try {
                val result = performGetRequest(url)
                if (!result.startsWith("Error")) {
                    return result
                }
                lastError = result
                delay(1000L * attempt) // 递增延迟
            } catch (e: Exception) {
                lastError = "Error on attempt $attempt: ${e.message ?: 'Unknown error'}"
                if (attempt == maxRetries) throw e
                delay(1000L * attempt)
            }
        }
        
        return "Failed after $maxRetries attempts. Last error: $lastError"
    }
}

/**
 * 主函数演示高级网络请求
 */
fun main() = runBlocking {
    val networkClient = AdvancedNetworkRequests()
    
    println("开始演示高级Kotlin协程网络请求...")
    
    // 基本GET请求
    println("\n1. 基本GET请求:")
    val getResult = networkClient.performGetRequest("https://httpbin.org/get")
    println("GET Response: ${getResult.take(150)}...")
    
    // POST请求
    println("\n2. POST请求:")
    val postData = """{"name": "Kotlin Coroutines", "purpose": "Network Requests"}"""
    val postResult = networkClient.performPostRequest("https://httpbin.org/post", postData)
    println("POST Response: ${postResult.take(150)}...")
    
    // 批量请求
    println("\n3. 批量请求:")
    val urls = listOf(
        "https://httpbin.org/uuid",
        "https://httpbin.org/user-agent",
        "https://httpbin.org/headers"
    )
    val batchResults = networkClient.performBatchRequests(urls)
    batchResults.forEachIndexed { index, result ->
        println("URL ${index + 1} result: ${result.take(100)}...")
    }
    
    // 带重试的请求
    println("\n4. 带重试机制的请求:")
    val retryResult = networkClient.performRequestWithRetry("https://httpbin.org/delay/1")
    println("Retry Response: ${retryResult.take(150)}...")
    
    println("\n所有高级网络请求完成!")
}