# Dart异步网络数据获取工具

此项目包含一个Dart程序，可以异步获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart` - 主要的Dart源代码文件
- `pubspec.yaml` - Dart项目的依赖配置文件

## 功能特性

1. 异步获取指定URL的数据
2. 生成随机文件名（格式为 `data_XXXXXXXXXX.dart`）
3. 将获取的数据保存到随机命名的.dart文件中
4. 包含错误处理机制

## 使用方法

1. 确保已安装Dart SDK
2. 在项目目录下运行以下命令安装依赖：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码结构

- `fetchNetworkDataAndSave()` - 主要的异步函数，用于获取网络数据并保存到文件
- `_generateRandomFileName()` - 辅助函数，用于生成随机文件名
- `main()` - 示例用法

## 依赖包

- `http: ^1.1.0` - 用于HTTP请求

## 示例

程序会从 `https://jsonplaceholder.typicode.com/posts/1` 获取示例数据并保存到随机命名的.dart文件中。