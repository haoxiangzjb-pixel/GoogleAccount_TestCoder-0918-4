import random
import string
import os

# Create a table (list of dictionaries) to store student grades
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# Function to calculate average grade
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    total = sum(student["grade"] for student in grades)
    return total / len(grades)

# Calculate average
average = calculate_average(student_grades)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase, k=10))
file_name = f"{random_name}.lua"

# Write the data to the randomly named file
with open(file_name, 'w') as file:
    file.write("-- Student grades data and average calculation\n")
    file.write("local data = {\n")
    file.write("    grades = {\n")
    
    for student in student_grades:
        file.write(f'        {{name = "{student["name"]}", grade = {student["grade"]}}},\n')
    
    file.write("    },\n")
    file.write(f"    average = {average:.2f}\n")
    file.write("}\n\n")
    file.write("return data\n")

print(f"Data saved to: {file_name}")
print(f"Average grade: {average:.2f}")

# Also create a readable version for verification
print("\nStudent Grades:")
for student in student_grades:
    print(f"{student['name']}: {student['grade']}")

print(f"\nAverage Grade: {average:.2f}")