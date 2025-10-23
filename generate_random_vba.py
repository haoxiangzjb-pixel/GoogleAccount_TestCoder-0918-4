import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with letters, numbers, and timestamp
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_part}_{timestamp}.vba"

def copy_macro_to_random_file():
    """Copy the original macro to a randomly named .vba file"""
    # Read the original macro content
    with open('/workspace/format_excel_macro.bas', 'r') as original_file:
        macro_content = original_file.read()
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    random_file_path = os.path.join('/workspace', random_filename)
    
    # Write the content to the new file
    with open(random_file_path, 'w') as random_file:
        random_file.write(macro_content)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_file_path

if __name__ == "__main__":
    random_file_path = copy_macro_to_random_file()
    print(f"Randomly named VBA file created at: {random_file_path}")