import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    # Generate a random string for the filename
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"format_macro_{random_string}_{timestamp}.vba"
    return filename

def copy_vba_content():
    # Read the original VBA content
    with open('format_excel_sheet.bas', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Write the content to the new file with random name
    with open(random_filename, 'w') as new_file:
        new_file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_filename = copy_vba_content()