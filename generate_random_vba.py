import random
import string
import os
import shutil

def generate_random_filename(extension=".vba"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Read the VBA macro content
    with open('/workspace/format_excel_macro.bas', 'r') as source_file:
        vba_content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename(".vba")
    random_filepath = os.path.join('/workspace', random_filename)
    
    # Write the VBA content to the randomly named file
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()