# 示例 Crystal 代码，演示使用 Shard 包管理器
# 需要配合 shard.yml 文件使用

require "json"
require "http/client"

# 定义一个用户模型
class User
  include JSON::Serializable

  property id : Int32
  property name : String
  property email : String

  def initialize(@id, @name, @email)
  end
end

# 模拟 API 客户端
class ApiClient
  BASE_URL = "https://api.example.com"

  def self.fetch_user(id : Int32) : User?
    begin
      response = HTTP::Client.get("#{BASE_URL}/users/#{id}")
      if response.status_code == 200
        return User.from_json(response.body)
      end
    rescue ex
      puts "获取用户失败: #{ex.message}"
    end
    nil
  end
end

# 主程序入口
def main
  puts "Crystal Shard 示例程序"
  puts "----------------------"

  # 创建一个本地用户对象
  user = User.new(1, "张三", "zhangsan@example.com")
  puts "创建用户: #{user.to_json}"

  # 注意：以下代码需要配置有效的 API 端点才能正常工作
  # fetched_user = ApiClient.fetch_user(1)
  # if fetched_user
  #   puts "获取到用户: #{fetched_user.name}"
  # end

  puts "\n提示：要使用第三方库，请创建 shard.yml 文件并运行 'shards install'"
  puts "示例 shard.yml 内容："
  puts <<-YAML
  dependencies:
    http-client:
      github: crystal-lang/http-client
      version: ~> 0.1.0
  YAML
end

main
