-- Script to generate a random-named Lua file containing student grades and average

-- Create a table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
    end
end

-- Calculate average
local average = calculateAverage(studentGrades)

-- Function to generate a random string
local function randomString(length)
    local result = ""
    math.randomseed(os.time())
    for i = 1, length do
        result = result .. string.char(math.random(97, 122)) -- ASCII codes for lowercase letters a-z
    end
    return result
end

-- Generate a random filename
local randomName = randomString(10)
local fileName = randomName .. ".lua"

-- Write the data to the randomly named file
local file = io.open(fileName, "w")
if file then
    file:write("-- Student grades data and average calculation\n")
    file:write("local data = {\n")
    file:write("    grades = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("        {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("    },\n")
    file:write("    average = " .. string.format("%.2f", average) .. "\n")
    file:write("}\n\n")
    file:write("return data\n")
    
    file:close()
    print("Data saved to: " .. fileName)
    print("Average grade: " .. string.format("%.2f", average))
else
    print("Error: Could not create file " .. fileName)
end