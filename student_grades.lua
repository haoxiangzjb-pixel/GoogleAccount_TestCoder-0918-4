-- Lua表存储学生成绩
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total = 0
local count = 0
for i, student in ipairs(studentGrades) do
    total = total + student.score
    count = count + 1
end

local average = total / count

-- 打印结果
print("学生列表:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.score)
end

print("总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. string.format("%.2f", average))

-- 将数据存储到表中以便保存
local result = {
    students = studentGrades,
    total = total,
    count = count,
    average = average
}

-- 返回结果表
return result