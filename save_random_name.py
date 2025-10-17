#!/usr/bin/env python3
"""
Script to save another Python script with a random filename.
"""

import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def main():
    # Read the content of the API script
    with open('/workspace/api_script.py', 'r') as source_file:
        content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the content to the new file with random name
    random_filepath = os.path.join('/workspace', random_filename)
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(content)
    
    print(f"API script saved to: {random_filepath}")

if __name__ == "__main__":
    main()