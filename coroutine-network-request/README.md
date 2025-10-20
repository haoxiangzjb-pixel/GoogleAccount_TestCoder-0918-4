# Kotlin协程网络请求示例

这个项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 功能特点

- 使用Kotlin协程进行异步网络请求
- 使用Ktor客户端库发起HTTP请求
- 生成随机文件名保存结果
- 将网络请求结果保存到随机命名的.kt文件中

## 依赖

- Kotlin 1.8.0
- kotlinx-coroutines-core 1.6.4
- Ktor client 2.3.0

## 运行方式

```bash
./gradlew run
```

## 代码说明

- `performNetworkRequest()`: 使用协程发起网络请求
- `generateRandomFileName()`: 生成随机文件名
- `saveToFile()`: 保存内容到随机命名的文件
- 主函数使用`runBlocking`、`async`和`await`进行协程操作