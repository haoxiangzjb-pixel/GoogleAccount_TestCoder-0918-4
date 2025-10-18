# 网络数据获取和保存程序

这个Dart程序演示了如何使用异步函数获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- `fetchAndSaveNetworkData(url)` - 异步获取指定URL的数据并保存到随机命名的.dart文件中
- `_generateRandomFileName()` - 生成随机的.dart文件名
- 包含错误处理和状态码检查

## 依赖项

- `http: ^1.1.0` - 用于网络请求

## 使用方法

1. 安装Dart SDK
2. 运行 `dart pub get` 安装依赖
3. 运行 `dart network_data_fetcher.dart` 执行程序

## 代码说明

- 程序使用`http.get()`方法异步获取网络数据
- 验证HTTP响应状态码，确保请求成功
- 使用`Random`类生成随机文件名
- 将获取的数据写入到新创建的.dart文件中

## 示例

程序中包含了使用JSONPlaceholder API的示例，获取一个帖子的信息并保存到随机命名的.dart文件中。