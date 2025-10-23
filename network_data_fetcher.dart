import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    HttpClient client = HttpClient();
    
    // 发起HTTP请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    
    // 添加请求头以避免被识别为机器人
    request.headers.set('User-Agent', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36');
    request.headers.set('Accept', 'application/json, text/plain, */*');
    request.headers.set('Accept-Language', 'en-US,en;q=0.9');
    request.headers.set('Accept-Encoding', 'gzip, deflate, br');
    request.headers.set('Connection', 'keep-alive');
    
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到随机命名的.dart文件中
    File file = File('/workspace/$randomFileName.dart');
    await file.writeAsString(responseBody);
    
    // 关闭HttpClient
    client.close();
    
    print('数据已成功保存到: $randomFileName.dart');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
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

// 示例用法
void main() async {
  try {
    // 示例：获取HTTP测试API的数据
    String fileName = await fetchAndSaveNetworkData('https://httpbin.org/get?test=data');
    print('文件名: $fileName.dart');
  } catch (e) {
    print('执行失败: $e');
  }
}