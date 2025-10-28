-- Function to generate a random filename
function generate_random_filename()
    local charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local filename = "grades_"
    
    math.randomseed(os.time())
    for i = 1, 8 do
        filename = filename .. charset:sub(math.random(1, #charset), math.random(1, #charset))
    end
    
    filename = filename .. ".lua"
    return filename
end

-- Student grades table
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculate_average(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate average
local avg = calculate_average(student_grades)

-- Generate random filename
local random_filename = generate_random_filename()

-- Create and write to the random-named file
local file = io.open(random_filename, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local student_grades = {\n")
    
    for name, grade in pairs(student_grades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    
    file:write("}\n\n")
    file:write(string.format("local average = %.2f\n", avg))
    file:write("print(\"Average grade: \" .. average)\n")
    
    file:close()
    
    print("Data saved to: " .. random_filename)
    print("Student Grades:")
    for name, grade in pairs(student_grades) do
        print(name .. ": " .. grade)
    end
    print("\nAverage Grade: " .. string.format("%.2f", avg))
else
    print("Error: Could not create file " .. random_filename)
end