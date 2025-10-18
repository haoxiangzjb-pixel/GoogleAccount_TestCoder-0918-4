# Filtered DataFrame saved to this file
import pandas as pd

filtered_data = {'Name': ['Bob', 'Charlie', 'Eve'], 'Age': [30, 35, 32], 'City': ['London', 'Paris', 'Sydney'], 'Salary': [60000, 70000, 65000]}
df_filtered = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df_filtered)
