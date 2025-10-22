import random
import string
from dataclasses import dataclass
from typing import Tuple
import json

@dataclass
class Point:
    """模拟Scala样例类的坐标点类"""
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()

def generate_random_filename(prefix="point_", suffix=".txt"):
    """生成随机文件名"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{prefix}{random_part}{suffix}"

def save_point_to_file(point: Point, directory="/workspace"):
    """将坐标点保存到随机命名的文件中"""
    filename = generate_random_filename()
    filepath = f"{directory}/{filename}"
    
    with open(filepath, 'w') as f:
        f.write(str(point))
    
    return filepath

# 创建坐标点实例
point = Point(3.5, 4.2)
print(f"创建的坐标点: {point}")

# 保存到随机命名的文件
filepath = save_point_to_file(point)
print(f"坐标点已保存到文件: {filepath}")

# 验证文件内容
with open(filepath, 'r') as f:
    content = f.read()
    
print(f"从文件中读取的内容: {content}")
print(f"文件路径: {filepath}")