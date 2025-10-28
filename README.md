# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求并将响应保存到随机命名的.kt文件中。

## 功能说明

- 使用Kotlin协程发起网络请求
- 通过`https://httpbin.org/get` API获取数据
- 生成随机文件名（格式：`network_response_xxxxxxxx.kt`）
- 将网络响应保存到随机命名的.kt文件中

## 文件说明

- `NetworkRequest.kt` - 主程序文件，包含协程网络请求实现
- `build.gradle.kts` - Gradle构建配置文件，包含协程依赖

## 依赖项

- Kotlin 1.9+
- kotlinx-coroutines-core 1.7.3

## 运行方法

要运行此程序，您需要安装Kotlin和Gradle：

```bash
# 使用Gradle运行
./gradlew run
```

程序执行后会：
1. 发起网络请求
2. 生成类似 `network_response_abcd1234.kt` 的随机文件名
3. 将网络响应保存到该文件中
4. 在控制台输出文件名和内容