-- 生成随机文件名的函数
local function randomString(length)
    local result = {}
    for i = 1, length do
        result[i] = string.char(math.random(97, 122)) -- 生成a-z的随机字符
    end
    return table.concat(result)
end

-- 加载之前创建的学生成绩脚本
local result = require("student_grades")

-- 生成随机文件名
local randomName = randomString(10) .. ".lua"
print("生成的随机文件名: " .. randomName)

-- 将结果保存到随机命名的文件中
local file = io.open(randomName, "w")
if file then
    file:write("-- 学生成绩和平均分结果\n")
    file:write("local studentData = {\n")
    file:write("  students = {\n")
    
    for i, student in ipairs(result.students) do
        file:write(string.format('    {name = "%s", score = %d},\n', student.name, student.score))
    end
    
    file:write("  },\n")
    file:write(string.format("  total = %.2f,\n", result.total))
    file:write(string.format("  count = %d,\n", result.count))
    file:write(string.format("  average = %.2f\n", result.average))
    file:write("}\n\n")
    file:write("return studentData\n")
    
    file:close()
    print("结果已保存到文件: " .. randomName)
else
    print("无法创建文件: " .. randomName)
end