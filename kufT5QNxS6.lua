-- Lua table storing student grades and calculating average score

-- Student grades table
local student_grades = {
    ["Frank"] = 91,
    ["Alice"] = 85,
    ["Charlie"] = 78,
    ["Eve"] = 88,
    ["Diana"] = 96,
    ["Bob"] = 92,
}

-- Function to calculate average grade
local function calculate_average(grades_table)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades_table) do
        sum = sum + grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate the average grade
local average_grade = calculate_average(student_grades)

-- Print the results
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Return the table and average for potential use
return {
    grades = student_grades,
    average = average_grade
}
