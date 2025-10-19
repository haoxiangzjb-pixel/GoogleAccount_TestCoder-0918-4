import random
import json

# Create a table to store student grades (represented as a Python dictionary)
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# Calculate the average
total_grades = sum(student["grade"] for student in student_grades)
average_grade = total_grades / len(student_grades)

# Print the results
print("Student Grades:")
for student in student_grades:
    print(f"{student['name']}: {student['grade']}")

print(f"\nAverage Grade: {average_grade:.2f}")

# Generate a random filename
random_name = f"student_results_{random.randint(1000, 9999)}.lua"

# Write the results to the randomly named file in Lua format
with open(random_name, "w") as file:
    file.write("-- Student Grades and Average Score\n")
    file.write("local results = {\n")
    file.write("    students = {\n")
    
    for i, student in enumerate(student_grades):
        # Add comma except for the last element
        comma = "," if i < len(student_grades) - 1 else ""
        file.write(f'        {{name = "{student["name"]}", grade = {student["grade"]}}}{comma}\n')
    
    file.write("    },\n")
    file.write(f'    average = {average_grade:.2f}\n')
    file.write("}\n\n")
    file.write("return results\n")

print(f"\nResults saved to: {random_name}")