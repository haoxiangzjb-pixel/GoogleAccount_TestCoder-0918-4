import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py", length=10):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for _ in range(length))
    return f"{random_string}{extension}"

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 32, 18, 47, 22, 35, 29, 51],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
        'Salary': [50000, 65000, 45000, 80000, 52000, 70000, 58000, 90000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print("\n" + "="*50 + "\n")
    
    # Filter the DataFrame (for example, people older than 30 with salary > 60000)
    filtered_df = df[(df['Age'] > 30) & (df['Salary'] > 60000)]
    
    print("Filtered DataFrame (Age > 30 and Salary > 60000):")
    print(filtered_df)
    print("\n" + "="*50 + "\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content to save to the file
    content = f"""# Filtered DataFrame saved to this file
# Generated on: {pd.Timestamp.now()}

import pandas as pd

# Filtered data
filtered_data = {filtered_df.to_dict(orient='list')}

# Create DataFrame from the saved data
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from this file:")
print(filtered_df)
"""
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Filtered DataFrame saved to '{random_filename}'")
    print(f"File contents:")
    print(content)
    
    return random_filename

if __name__ == "__main__":
    filename = filter_and_save_dataframe()