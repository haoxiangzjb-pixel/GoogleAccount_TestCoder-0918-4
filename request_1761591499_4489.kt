// 使用Kotlin协程发起的网络请求示例
// 响应保存于: 2025-10-27 18:58:19

// 模拟的网络响应数据
val networkResponse = """{
  "status": "success",
  "data": {
    "message": "Hello from network request",
    "timestamp": 1761591499005,
    "id": 2930
  }
}"""

// 模拟的协程函数
suspend fun performNetworkRequest(): String {
    // 这里会实际发起网络请求
    // 例如使用Ktor或OkHttp配合协程
    return networkResponse
}

// 使用示例
/*
runBlocking {
    val response = performNetworkRequest()
    println("网络请求响应: $response")
}
*/
