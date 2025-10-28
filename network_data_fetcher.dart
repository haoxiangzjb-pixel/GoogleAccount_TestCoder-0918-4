import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http库需要添加http包依赖
    // 在pubspec.yaml中添加: http: ^0.13.5
    final HttpClient client = HttpClient();
    
    // 解析URL
    Uri uri = Uri.parse(url);
    
    // 创建HTTP请求
    HttpClientRequest request = await client.getUrl(uri);
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    
    // 创建完整的文件路径
    String filePath = '$saveDirectory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    
    // 关闭HTTP客户端
    client.close();
    
    return filePath;
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 使用http包的版本（需要添加依赖）
Future<String> fetchAndSaveNetworkDataWithHttp(String url, {String? directory}) async {
  // 注意：需要在pubspec.yaml中添加依赖: http: ^0.13.5
  
  try {
    // 使用http包获取数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 确定保存目录
      String saveDirectory = directory ?? Directory.current.path;
      
      // 创建完整的文件路径
      String filePath = '$saveDirectory/$randomFileName.dart';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $filePath');
      
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  StringBuffer buffer = StringBuffer();
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

/// 示例用法
void main() async {
  try {
    // 示例：获取JSONPlaceholder的数据并保存
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkDataWithHttp(url);
    print('文件已保存到: $savedFilePath');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}