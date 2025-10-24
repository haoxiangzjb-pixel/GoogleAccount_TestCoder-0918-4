import random
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
total_score = sum(student["score"] for student in student_grades)
student_count = len(student_grades)
average_score = total_score / student_count

# 生成随机文件名
random_filename = f"grades_{random.randint(10000, 99999)}.lua"

# 创建Lua格式的内容
lua_content = f"""-- 学生成绩数据
local student_grades = {{
"""

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += "}\n\n"
lua_content += f"""-- 统计信息
-- 总分: {total_score}
-- 学生人数: {student_count}
-- 平均分: {average_score:.2f}

local total_score = {total_score}
local student_count = {student_count}
local average_score = {average_score:.2f}

return {{
    students = student_grades,
    total_score = {total_score},
    student_count = {student_count},
    average_score = {average_score:.2f}
}}
"""

# 写入文件
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"学生成绩数据已保存到文件: {random_filename}")

# 同时也打印一些统计信息
print("\n学生成绩列表:")
for student in student_grades:
    print(f"  {student['name']}: {student['score']}")

print(f"\n总分: {total_score}")
print(f"学生人数: {student_count}")
print(f"平均分: {average_score:.2f}")