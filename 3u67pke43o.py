# This file was generated with filtered data
# Filtered on: Age > 28

import pandas as pd

# Filtered DataFrame
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Eve', 'Age': 32, 'City': 'Sydney', 'Salary': 65000}, {'Name': 'Grace', 'Age': 31, 'City': 'Madrid', 'Salary': 68000}, {'Name': 'Henry', 'Age': 29, 'City': 'Rome', 'Salary': 58000}]

# Create DataFrame from the filtered data
filtered_dataframe = pd.DataFrame(data)

print("Filtered DataFrame loaded from this file:")
print(filtered_dataframe)
