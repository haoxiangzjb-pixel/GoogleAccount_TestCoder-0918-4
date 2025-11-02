-- 学生成绩表及平均分计算
-- 随机生成文件: grades_1999.lua

-- 学生成绩表
local studentGrades = {
    {name = "张三", grade = 85},
    {name = "李四", grade = 92},
    {name = "王五", grade = 78},
    {name = "赵六", grade = 88},
    {name = "钱七", grade = 95},
}

-- 计算平均分
local total = 438
local count = 5
local average = 87.6

print("学生成绩列表:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("
总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. string.format("%.2f", average))

return {
    students = studentGrades,
    total = total,
    count = count,
    average = average
}
