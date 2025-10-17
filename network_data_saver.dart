import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用dart:io中的Random生成随机文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    // 随机选择数字(0-9)或字母(A-Z, a-z)
    int charCode;
    int choice = random.nextInt(3);
    
    if (choice == 0) {
      charCode = random.nextInt(10) + 48; // 数字 0-9
    } else if (choice == 1) {
      charCode = random.nextInt(26) + 65; // 大写字母 A-Z
    } else {
      charCode = random.nextInt(26) + 97; // 小写字母 a-z
    }
    
    randomString += String.fromCharCode(charCode);
  }
  
  return '${randomString}_data.dart';
}

/// 示例使用
void main() async {
  // 示例：获取JSONPlaceholder的用户数据
  String url = 'https://jsonplaceholder.typicode.com/users';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('成功保存数据到文件: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}