import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      final responseBody = response.body;
      
      // 生成随机文件名
      final randomFileName = _generateRandomFileName();
      final file = File(randomFileName);
      
      // 将数据写入文件
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();
  final StringBuffer buffer = StringBuffer();
  
  // 生成8个随机字符的文件名
  for (int i = 0; i < 8; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return '${buffer.toString()}.dart';
}

/// 示例用法
void main() async {
  // 示例URL，您可以替换为任何有效的URL
  const url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    print('尝试获取网络数据...');
    final fileName = await fetchAndSaveNetworkData(url);
    print('文件创建成功: $fileName');
    
    // 验证文件内容
    final file = File(fileName);
    if (await file.exists()) {
      print('\\n文件内容预览:');
      final content = await file.readAsString();
      print(content.length > 200 ? content.substring(0, 200) + '...' : content);
    }
  } catch (e) {
    print('执行失败: $e');
  }
}