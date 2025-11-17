#!/usr/bin/env python3
"""
Script that reads a Python script and saves it to a randomly named .py file.
"""

import os
import random
import string
from pathlib import Path

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def read_source_script(source_path):
    """Read the content of the source script."""
    with open(source_path, 'r') as file:
        return file.read()

def save_to_random_file(content, output_dir="/workspace"):
    """Save content to a randomly named .py file."""
    random_filename = generate_random_filename()
    output_path = os.path.join(output_dir, random_filename)
    
    # Make sure the filename is unique
    counter = 0
    while os.path.exists(output_path):
        random_filename = generate_random_filename()
        output_path = os.path.join(output_dir, random_filename)
        counter += 1
        if counter > 100:  # Safety check to avoid infinite loops
            raise Exception("Could not generate a unique filename after 100 attempts")
    
    with open(output_path, 'w') as file:
        file.write(content)
    
    return output_path

if __name__ == "__main__":
    # Read the REST API script
    source_script_path = "/workspace/rest_api_script.py"
    script_content = read_source_script(source_script_path)
    
    # Save it to a randomly named file
    random_file_path = save_to_random_file(script_content)
    
    print(f"Script saved to: {random_file_path}")