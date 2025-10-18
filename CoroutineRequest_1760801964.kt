import kotlinx.coroutines.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 发起GET请求的挂起函数
     */
    suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI(url))
                .timeout(Duration.ofSeconds(10))
                .header("Accept", "application/json")
                .GET()
                .build()
            
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            response.body()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 发起POST请求的挂起函数
     */
    suspend fun makePostRequest(url: String, body: String): String = withContext(Dispatchers.IO) {
        try {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI(url))
                .timeout(Duration.ofSeconds(10))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(body))
                .build()
            
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            response.body()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 并发发起多个网络请求
     */
    suspend fun makeConcurrentRequests() {
        val urls = listOf(
            "https://httpbin.org/get",
            "https://jsonplaceholder.typicode.com/posts/1",
            "https://api.github.com/users/octocat"
        )
        
        val requests = urls.map { url ->
            async { makeGetRequest(url) }
        }
        
        val results = awaitAll(*requests.toTypedArray())
        results.forEachIndexed { index, result ->
            println("Response from ${urls[index]}: ${result.take(100)}...")
        }
    }
}

/**
 * 主函数演示协程网络请求
 */
fun main() = runBlocking {
    val networkClient = NetworkRequestWithCoroutines()
    
    println("开始演示Kotlin协程网络请求...")
    
    // 单个请求示例
    println("\n1. 单个GET请求:")
    val response = networkClient.makeGetRequest("https://httpbin.org/get")
    println("Response: ${response.take(200)}...")
    
    // 并发请求示例
    println("\n2. 并发请求:")
    networkClient.makeConcurrentRequests()
    
    // POST请求示例
    println("\n3. POST请求:")
    val postBody = """{"title": "Kotlin Coroutines", "body": "Making network requests with coroutines", "userId": 1}"""
    val postResponse = networkClient.makePostRequest("https://jsonplaceholder.typicode.com/posts", postBody)
    println("POST Response: ${postResponse.take(200)}...")
    
    println("\n所有请求完成!")
}