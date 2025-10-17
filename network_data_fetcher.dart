import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 设置请求头
    Map<String, String> headers = {
      'User-Agent': 'Dart/NetworkDataFetcher 1.0',
      'Accept': 'application/json',
    };
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据写入随机命名的.dart文件
      File file = File('/workspace/$randomFileName.dart');
      await file.writeAsString(response.body);
      
      print('数据已保存到 ${file.path}');
      return file.path;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)])
      .join();
  
  return 'data_$randomString';
}

/// 主函数示例
void main() async {
  // 示例：获取一个公开API的数据并保存
  try {
    String filePath = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('文件已成功创建: $filePath');
  } catch (e) {
    print('操作失败: $e');
  }
}