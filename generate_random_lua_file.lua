-- 生成随机命名的Lua文件并保存学生成绩数据

-- 引入学生成绩数据
local student_data = require("student_grades")

-- 生成随机文件名
local random_name = "grades_" .. math.random(10000, 99999) .. ".lua"

-- 打开文件进行写入
local file = io.open(random_name, "w")

if file then
    -- 写入Lua表数据
    file:write("-- 学生成绩数据\n")
    file:write("local student_grades = {\n")
    
    for i, student in ipairs(student_data.students) do
        file:write(string.format('    {name = "%s", score = %d},\n', student.name, student.score))
    end
    
    file:write("}\n\n")
    
    -- 写入统计信息
    file:write(string.format("-- 总分: %d\n", student_data.total_score))
    file:write(string.format("-- 学生人数: %d\n", student_data.student_count))
    file:write(string.format("-- 平均分: %.2f\n", student_data.average_score))
    
    -- 写入统计信息作为Lua变量
    file:write(string.format("local total_score = %d\n", student_data.total_score))
    file:write(string.format("local student_count = %d\n", student_data.student_count))
    file:write(string.format("local average_score = %.2f\n", student_data.average_score))
    
    -- 返回数据
    file:write("\nreturn {\n")
    file:write("    students = student_grades,\n")
    file:write(string.format("    total_score = %d,\n", student_data.total_score))
    file:write(string.format("    student_count = %d,\n", student_data.student_count))
    file:write(string.format("    average_score = %.2f\n", student_data.average_score))
    file:write("}\n")
    
    -- 关闭文件
    file:close()
    
    print("学生成绩数据已保存到文件: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end