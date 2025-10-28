# Dart 网络数据获取器

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- `fetchAndSaveNetworkData(String url, {String? directory})`: 使用Dart内置的HttpClient获取网络数据
- `fetchAndSaveNetworkDataWithHttp(String url, {String? directory})`: 使用http包获取网络数据（推荐）
- `_generateRandomFileName()`: 生成随机文件名
- 支持自定义保存目录

## 依赖

要使用此程序，您需要在`pubspec.yaml`中添加以下依赖：

```yaml
dependencies:
  http: ^0.13.5
```

## 使用方法

1. 安装依赖：
```bash
dart pub get
```

2. 运行程序：
```bash
dart network_data_fetcher.dart
```

## 示例

```dart
void main() async {
  try {
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkDataWithHttp(url);
    print('文件已保存到: $savedFilePath');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}
```

该程序会从指定URL获取数据，并将其保存到一个随机命名的.dart文件中（例如：aB3dE5fG7h.dart）。