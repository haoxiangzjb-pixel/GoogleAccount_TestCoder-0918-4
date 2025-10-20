import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print()

# Filter the DataFrame (for example, people older than 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)
print()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create content for the new file
file_content = f'''# This file was generated with filtered data
# Filtered on: Age > 28

import pandas as pd

# Filtered DataFrame
data = {filtered_df.to_dict('records')}

# Create DataFrame from the filtered data
filtered_dataframe = pd.DataFrame(data)

print("Filtered DataFrame loaded from this file:")
print(filtered_dataframe)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"Filtered DataFrame saved to: {random_filename}")
print(f"File content preview:")
print(file_content)