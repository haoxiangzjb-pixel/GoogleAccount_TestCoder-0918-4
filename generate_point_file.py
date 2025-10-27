import uuid

# 定义坐标点类（模拟Scala样例类）
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"

# 创建一个坐标点实例
point = Point(3.5, 7.2)

# 生成随机文件名
file_name = f"point_{str(uuid.uuid4())[:8]}.txt"
file_path = f"/workspace/{file_name}"

# 将坐标点信息保存到文件
with open(file_path, 'w') as file:
    file.write(str(point))

print(f"坐标点已保存到文件: {file_path}")
print(f"坐标点信息: {point}")
print(f"文件内容: {open(file_path).read()}")