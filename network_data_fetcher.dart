import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// 
/// [url] - 要获取数据的URL
/// [directory] - 保存文件的目录，默认为当前目录
/// 返回生成的文件路径
Future<String> fetchNetworkDataAndSave(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(response.body);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // 生成10位随机字符串
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return 'data_$randomString';
}

/// 示例用法
void main() async {
  // 示例：获取一个公开API的数据
  try {
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchNetworkDataAndSave(url);
    print('成功保存文件: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
}