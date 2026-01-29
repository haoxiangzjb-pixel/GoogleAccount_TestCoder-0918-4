# 使用Shards包管理器的Crystal示例代码
# 这是一个简单的HTTP客户端示例

require "http/client"
require "json"

# 一个简单的用户类
class User
  property name : String
  property age : Int32

  def initialize(@name : String, @age : Int32)
  end

  def to_json
    JSON.build do |json|
      json.object do
        json.field "name", @name
        json.field "age", @age
      end
    end
  end
end

# 使用HTTP客户端的函数
def fetch_data(url : String)
  response = HTTP::Client.get(url)
  puts "状态码: #{response.status_code}"
  puts "响应内容: #{response.body}"
  response.body
rescue e : HTTP::Client::Error
  puts "HTTP错误: #{e.message}"
  nil
end

# 主程序入口
def main
  puts "欢迎使用Crystal Shards示例程序"
  
  # 创建用户实例
  user = User.new("Alice", 30)
  puts "用户信息: #{user.name}, #{user.age}岁"
  puts "JSON输出: #{user.to_json}"
  
  # 示例：如果需要，可以取消注释来测试HTTP请求
  # fetch_data("https://httpbin.org/get")
  
  puts "程序执行完成！"
end

main
