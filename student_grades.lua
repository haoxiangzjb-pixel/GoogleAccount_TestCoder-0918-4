-- Lua表存储学生成绩并计算平均分

-- 学生成绩表
local studentGrades = {
    {name = "张三", grade = 85},
    {name = "李四", grade = 92},
    {name = "王五", grade = 78},
    {name = "赵六", grade = 88},
    {name = "钱七", grade = 95}
}

-- 计算平均分
local total = 0
for i, student in ipairs(studentGrades) do
    total = total + student.grade
end

local average = total / #studentGrades

-- 打印结果
print("学生成绩列表:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\n总分: " .. total)
print("学生人数: " .. #studentGrades)
print("平均分: " .. string.format("%.2f", average))

-- 返回数据以便其他脚本使用
return {
    students = studentGrades,
    total = total,
    count = #studentGrades,
    average = average
}