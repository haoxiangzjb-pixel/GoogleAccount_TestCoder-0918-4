import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame (e.g., people older than 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)
print("\n")

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as file:
    file.write("# Filtered DataFrame saved to this file\n\n")
    file.write("import pandas as pd\n\n")
    file.write("# Filtered DataFrame:\n")
    file.write(f"filtered_data = {filtered_df.to_dict()}\n\n")
    file.write("# Convert back to DataFrame:\n")
    file.write("df_filtered = pd.DataFrame(filtered_data)\n")
    file.write("print('Filtered DataFrame:')\n")
    file.write("print(df_filtered)\n")

print(f"Filtered DataFrame saved to: {random_filename}")