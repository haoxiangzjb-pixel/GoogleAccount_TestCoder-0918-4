import random
import string
import os

def generate_random_vba_file():
    # Read the VBA macro template
    with open('/workspace/format_macro_template.vba', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.vba"
    
    # Save the VBA macro with the random filename
    full_path = os.path.join('/workspace', random_filename)
    with open(full_path, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {full_path}")
    return full_path

if __name__ == "__main__":
    generate_random_vba_file()