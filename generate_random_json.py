import json
import random
import string

# 模拟API响应数据
api_response = {
  "status": "success",
  "data": {
    "users": [
      {
        "id": 1,
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "active": True
      },
      {
        "id": 2,
        "name": "Jane Smith",
        "email": "jane.smith@example.com",
        "age": 25,
        "active": True
      },
      {
        "id": 3,
        "name": "Bob Johnson",
        "email": "bob.johnson@example.com",
        "age": 35,
        "active": False
      }
    ],
    "total": 3,
    "page": 1,
    "limit": 10
  },
  "message": "Users retrieved successfully",
  "timestamp": "2023-10-23T10:30:00Z"
}

# 生成随机文件名
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"api_response_{random_string}.json"

# 将数据保存到随机命名的JSON文件
random_filename = generate_random_filename()
with open(random_filename, 'w') as file:
    json.dump(api_response, file, indent=2)

print(f"API响应数据已保存到文件: {random_filename}")