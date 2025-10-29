# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame saved as a dictionary
filtered_data = [{'Name': 'Alice', 'Age': 25, 'City': 'New York', 'Salary': 50000}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}, {'Name': 'Eva', 'Age': 22, 'City': 'Sydney', 'Salary': 45000}, {'Name': 'Henry', 'Age': 29, 'City': 'Rome', 'Salary': 58000}]

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated file:")
print(df_filtered)
