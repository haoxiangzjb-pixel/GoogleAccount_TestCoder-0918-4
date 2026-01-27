import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件
Future<void> fetchAndSaveNetworkData(String url) async {
  try {
    // 生成随机文件名（使用时间戳和随机数）
    final random = Random();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomNum = random.nextInt(10000);
    final fileName = 'data_$timestamp_$randomNum.dart';
    
    print('正在从 $url 获取数据...');
    
    // 发起HTTP请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 解析响应数据
      final data = response.body;
      
      // 创建.dart文件内容格式
      final dartContent = _createDartFileContent(data);
      
      // 保存到文件
      await File(fileName).writeAsString(dartContent);
      
      print('成功！数据已保存到文件: $fileName');
      print('文件大小: ${dartContent.length} 字符');
    } else {
      print('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
  }
}

/// 创建.dart文件内容
String _createDartFileContent(dynamic data) {
  // 将数据转换为JSON字符串
  final jsonString = jsonEncode(data);
  
  // 生成Dart代码内容
  return '''// 自动生成的数据文件
// 来源: 网络API
// 生成时间: ${DateTime.now()}

const String networkData = $jsonString;

// 如果需要解析为对象，可以添加以下代码:
/*
class NetworkData {
  const NetworkData({
    required this.data,
  });
  
  factory NetworkData.fromJson(Map<String, dynamic> json) {
    return NetworkData(
      data: json['data'] as String,
    );
  }
  
  final String data;
}
*/
''';
}

/// 使用示例
void main() async {
  // 示例1: 获取公共API数据
  await fetchAndSaveNetworkData('https://api.github.com/users/github');
  
  // 示例2: 获取JSONPlaceholder数据
  // await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
  
  // 示例3: 获取天气数据
  // await fetchAndSaveNetworkData('https://wttr.in/?format=j1');
}