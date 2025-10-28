import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Read the content from the template file
    with open('/workspace/api_script_template.py', 'r') as template_file:
        content = template_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Write the content to the new random filename
    with open(random_filepath, 'w') as new_file:
        new_file.write(content)
    
    print(f"REST API script saved to: {random_filepath}")

if __name__ == "__main__":
    main()