# Crystal 示例程序 - 使用 Shard 包管理器
# 此文件演示如何定义和使用 shard 依赖

require "json"
require "http/client"

# 一个简单的用户模型
class User
  include JSON::Serializable

  property id : Int32
  property name : String
  property email : String

  def initialize(@id : Int32, @name : String, @email : String)
  end
end

# 演示 HTTP 请求功能（通常需要使用 http-client shard）
module ApiClient
  BASE_URL = "https://api.example.com"

  def self.fetch_users : Array(User)
    response = HTTP::Client.get("#{BASE_URL}/users")
    
    if response.status_code == 200
      User.from_json_array?(response.body) || [] of User
    else
      [] of User
    end
  rescue ex
    puts "Error fetching users: #{ex.message}"
    [] of User
  end
end

# 主程序入口
def main
  puts "Crystal Shard 示例程序"
  puts "=" * 40
  
  # 创建一些示例用户
  users = [
    User.new(1, "Alice", "alice@example.com"),
    User.new(2, "Bob", "bob@example.com"),
    User.new(3, "Charlie", "charlie@example.com")
  ]
  
  puts "\n用户列表:"
  users.each do |user|
    puts "  ID: #{user.id}, 姓名: #{user.name}, 邮箱: #{user.email}"
  end
  
  # 序列化为 JSON
  json_output = users.to_json
  puts "\nJSON 输出:"
  puts json_output
  
  # 反序列化示例
  parsed_users = User.from_json_array(json_output)
  puts "\n解析后的用户数量: #{parsed_users.size}"
  
  puts "\n程序执行完毕!"
end

main
