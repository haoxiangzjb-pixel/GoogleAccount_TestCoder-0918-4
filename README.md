# Kotlin协程网络请求示例

本项目演示如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中。

## 项目结构

- `src/main/kotlin/Main.kt` - 主程序文件，包含使用Ktor客户端发起网络请求的代码
- `build.gradle.kts` - Gradle构建配置文件
- `kotlin_coroutine_network_request_demo.kt` - 演示文件（模拟网络请求）

## 主要功能

1. 使用Kotlin协程发起HTTP请求
2. 从网络获取数据
3. 生成随机文件名
4. 将网络响应保存到随机命名的.kt文件中

## 使用的依赖

- `kotlinx-coroutines-core` - Kotlin协程核心库
- `ktor-client-cio` - Ktor HTTP客户端
- `gson` - JSON处理库

## 代码说明

在 `Main.kt` 文件中：

1. 创建了Ktor HTTP客户端
2. 使用 `kotlinx.coroutines` 发起异步网络请求
3. 通过 `UUID.randomUUID()` 生成随机文件名
4. 将响应内容写入随机命名的 `.kt` 文件

## 运行方法

```bash
# 如果环境支持Gradle
./gradlew run

# 或者在IDE中直接运行Main.kt文件
```

## 注意事项

- 由于运行环境限制，实际运行可能需要适当的依赖管理工具
- 网络请求需要有效的网络连接
- 随机生成的.kt文件会保存在项目根目录下