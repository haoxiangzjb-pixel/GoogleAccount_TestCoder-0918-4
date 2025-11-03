import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'New York', 'Tokyo', 'London'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)
print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame - select people older than 29 and living in New York or London
filtered_df = df[(df['Age'] > 29) & (df['City'].isin(['New York', 'London']))]
print("Filtered DataFrame (Age > 29 and City in ['New York', 'London']):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Read the current script content and save it to the randomly named .py file
with open(__file__, 'r') as current_file:
    script_content = current_file.read()

with open(random_filename, 'w') as f:
    f.write(script_content)
    
print(f"Script saved to {random_filename}")