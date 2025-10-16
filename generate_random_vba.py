import random
import string
import os
from datetime import datetime

def generate_random_vba_file():
    # Read the original VBA macro
    with open('/workspace/format_excel_macro.vba', 'r') as f:
        vba_code = f.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    random_filename = f"{random_name}.vba"
    
    # Write the VBA code to the randomly named file
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(vba_code)
    
    print(f"VBA macro saved to: /workspace/{random_filename}")
    return random_filename

# Generate the random .vba file
random_vba_file = generate_random_vba_file()