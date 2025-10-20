import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of letters and numbers
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_string}_{timestamp}.vba"

def copy_macro_to_random_file():
    """Copy the existing macro file to a randomly named .vba file"""
    source_file = "format_excel_macro.bas"
    random_filename = generate_random_vba_filename()
    
    # Check if source file exists
    if not os.path.exists(source_file):
        print(f"Source file {source_file} does not exist!")
        return
    
    # Copy the content from source to the new random filename
    with open(source_file, 'r') as src:
        content = src.read()
    
    with open(random_filename, 'w') as dst:
        dst.write(content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    copy_macro_to_random_file()