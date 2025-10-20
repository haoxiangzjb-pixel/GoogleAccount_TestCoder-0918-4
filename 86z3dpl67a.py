# This file was generated with a filtered DataFrame
import pandas as pd

# Original DataFrame:
#       Name  Age      City  Salary
# 0    Alice   25  New York   50000
# 1      Bob   30    London   60000
# 2  Charlie   35     Paris   70000
# 3    Diana   28     Tokyo   55000
# 4      Eve   32    Sydney   65000
# 5    Frank   27    Berlin   52000
# 6    Grace   31    Madrid   68000
# 7    Henry   29      Rome   58000

# Filtered DataFrame (Age > 28 and Salary > 55000):
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 4: 'Eve', 6: 'Grace', 7: 'Henry'}, 'Age': {1: 30, 2: 35, 4: 32, 6: 31, 7: 29}, 'City': {1: 'London', 2: 'Paris', 4: 'Sydney', 6: 'Madrid', 7: 'Rome'}, 'Salary': {1: 60000, 2: 70000, 4: 65000, 6: 68000, 7: 58000}}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame:")
print(filtered_df)
