-- 学生成绩数据
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95},
}

-- 统计信息
-- 总分: 438
-- 学生人数: 5
-- 平均分: 87.60

local total_score = 438
local student_count = 5
local average_score = 87.60

return {
    students = student_grades,
    total_score = 438,
    student_count = 5,
    average_score = 87.60
}
