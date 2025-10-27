# Filtered DataFrame saved to this file
# Generated on: 2025-10-27 17:06:08.810034

import pandas as pd

# Filtered data
filtered_data = {'Name': ['Bob', 'David', 'Frank', 'Henry'], 'Age': [32, 47, 35, 51], 'City': ['London', 'Tokyo', 'Berlin', 'Madrid'], 'Salary': [65000, 80000, 70000, 90000]}

# Create DataFrame from the saved data
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from this file:")
print(filtered_df)
