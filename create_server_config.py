#!/usr/bin/env python3
import json
import random
import string

# Generate a random filename with .json extension
def generate_random_filename():
    # Create a random string of 10 characters (letters and digits)
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.json"

# Define server configuration
server_config = {
    "port": 8080,
    "host": "localhost",
    "debug_mode": True
}

# Generate random filename
filename = generate_random_filename()

# Write the configuration to the JSON file
with open(filename, 'w') as config_file:
    json.dump(server_config, config_file, indent=4)

print(f"Server configuration saved to: {filename}")