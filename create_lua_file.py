import random
import string

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
total = sum(student["score"] for student in student_grades)
count = len(student_grades)
average = total / count

# 打印结果
print("学生列表:")
for student in student_grades:
    print(f"  {student['name']}: {student['score']}")

print(f"总分: {total}")
print(f"学生人数: {count}")
print(f"平均分: {average:.2f}")

# 生成随机文件名
random_name = ''.join(random.choices(string.ascii_lowercase, k=10)) + ".lua"
print(f"生成的随机文件名: {random_name}")

# 将结果保存到随机命名的Lua文件中
with open(random_name, 'w', encoding='utf-8') as file:
    file.write("-- 学生成绩和平均分结果\n")
    file.write("local studentData = {\n")
    file.write("  students = {\n")
    
    for student in student_grades:
        file.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
    
    file.write("  },\n")
    file.write(f"  total = {total},\n")
    file.write(f"  count = {count},\n")
    file.write(f"  average = {average:.2f}\n")
    file.write("}\n\n")
    file.write("return studentData\n")

print(f"结果已保存到文件: {random_name}")