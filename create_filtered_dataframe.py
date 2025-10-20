import pandas as pd
import random
import string
import os

def create_sample_dataframe():
    """Create a sample DataFrame with some data"""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
    }
    df = pd.DataFrame(data)
    return df

def filter_dataframe(df):
    """Filter the DataFrame based on some criteria"""
    # Filter for people older than 28 and with salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    return filtered_df

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create the sample DataFrame
    original_df = create_sample_dataframe()
    
    # Filter the DataFrame
    filtered_df = filter_dataframe(original_df)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new Python file
    file_content = f'''# This file was generated with a filtered DataFrame
import pandas as pd

# Original DataFrame:
# {original_df.to_string().replace(chr(10), chr(10)+"# ")}

# Filtered DataFrame (Age > 28 and Salary > 55000):
filtered_data = {filtered_df.to_dict()}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame:")
print(filtered_df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(file_content)
    
    print(f"Original DataFrame:")
    print(original_df)
    print(f"\nFiltered DataFrame (Age > 28 and Salary > 55000):")
    print(filtered_df)
    print(f"\nFiltered DataFrame saved to: {random_filename}")

if __name__ == "__main__":
    main()