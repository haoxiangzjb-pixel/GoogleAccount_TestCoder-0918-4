#!/usr/bin/env lua

-- Script to generate a random named Lua file containing student grades table and average calculation

-- Function to generate a random string of specified length
local function random_string(length)
    local result = {}
    for i = 1, length do
        -- Generate random character (alphanumeric)
        local char_type = math.random(3)
        if char_type == 1 then -- digit
            table.insert(result, string.char(math.random(48, 57)))
        elseif char_type == 2 then -- uppercase letter
            table.insert(result, string.char(math.random(65, 90)))
        else -- lowercase letter
            table.insert(result, string.char(math.random(97, 122)))
        end
    end
    return table.concat(result)
end

-- Create a table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
    ["Frank"] = 91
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

-- Generate a random filename
local random_filename = random_string(10) .. ".lua"

-- Create and write to the random named file
local file = io.open(random_filename, "w")
if file then
    file:write("-- Lua table storing student grades and calculating average score\n")
    file:write("\n-- Student grades table\n")
    file:write("local student_grades = {\n")
    
    for name, grade in pairs(student_grades) do
        file:write(string.format('    ["%s"] = %d,\n', name, grade))
    end
    
    file:write("}\n\n")
    
    file:write("-- Function to calculate average grade\n")
    file:write("local function calculate_average(grades_table)\n")
    file:write("    local sum = 0\n")
    file:write("    local count = 0\n")
    file:write("    \n")
    file:write("    for name, grade in pairs(grades_table) do\n")
    file:write("        sum = sum + grade\n")
    file:write("        count = count + 1\n")
    file:write("    end\n")
    file:write("    \n")
    file:write("    if count > 0 then\n")
    file:write("        return sum / count\n")
    file:write("    else\n")
    file:write("        return 0\n")
    file:write("    end\n")
    file:write("end\n\n")
    
    file:write("-- Calculate the average grade\n")
    file:write(string.format("local average_grade = calculate_average(student_grades)\n\n"))
    
    file:write("-- Print the results\n")
    file:write('print("Student Grades:")\n')
    file:write("for name, grade in pairs(student_grades) do\n")
    file:write('    print(name .. ": " .. grade)\n')
    file:write("end\n\n")
    
    file:write('print("\\nAverage Grade: " .. string.format("%.2f", average_grade))\n\n')
    
    file:write("-- Return the table and average for potential use\n")
    file:write("return {\n")
    file:write("    grades = student_grades,\n")
    file:write("    average = average_grade\n")
    file:write("}\n")
    
    file:close()
    
    print("Random Lua file created: " .. random_filename)
    print("File contains student grades table and average calculation.")
else
    print("Error: Could not create file " .. random_filename)
end