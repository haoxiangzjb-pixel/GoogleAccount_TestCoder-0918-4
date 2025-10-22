# Dart 异步网络数据获取项目

这个项目演示了如何使用Dart编写异步函数来获取网络数据，并将其保存到随机命名的.dart文件中。

## 功能特点

- 异步网络请求获取数据
- 生成随机文件名保存数据
- 自动创建输出目录
- 错误处理机制

## 代码结构

- `bin/main.dart`: 包含主要的异步函数和示例用法
- `pubspec.yaml`: 项目依赖配置

## 使用方法

1. 确保已安装Dart SDK
2. 获取依赖包:
   ```bash
   dart pub get
   ```
3. 运行程序:
   ```bash
   dart run
   ```

## 主要函数

`fetchAndSaveNetworkData(String url, {String? directory})` - 异步获取指定URL的数据并保存到随机命名的.dart文件中。如果提供了directory参数，则文件会保存到指定目录，否则默认保存到output目录。

## 示例

程序默认会从 `https://jsonplaceholder.typicode.com/posts/1` 获取JSON数据并保存。

## 依赖

- `http`: 用于发起HTTP请求