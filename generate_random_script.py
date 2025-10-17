import os
import random
import string
import shutil

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def copy_script_to_random_file():
    """Copy the API script to a randomly named .py file."""
    source_file = "/workspace/api_script.py"
    
    # Check if the source file exists
    if not os.path.exists(source_file):
        print(f"Source file {source_file} does not exist!")
        return
    
    # Generate a random filename
    random_filename = generate_random_filename()
    destination_path = f"/workspace/{random_filename}"
    
    # Copy the file
    shutil.copy2(source_file, destination_path)
    
    print(f"API script copied to randomly named file: {destination_path}")

if __name__ == "__main__":
    copy_script_to_random_file()