-- Lua table storing student grades and calculating average score
local student_grades = {
    ['Alice'] = 85,
    ['Bob'] = 92,
    ['Charlie'] = 78,
    ['Diana'] = 96,
    ['Eve'] = 88
}

-- Function to calculate average
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, score in pairs(grades) do
        total = total + score
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Print all student grades
print('Student Grades:')
for name, score in pairs(student_grades) do
    print(name .. ': ' .. score)
end

-- Calculate and print average
local average = calculate_average(student_grades)
print('
Average Score: ' .. string.format('%.2f', average))

-- Return grades table and average
return {
    grades = student_grades,
    average = average
}
