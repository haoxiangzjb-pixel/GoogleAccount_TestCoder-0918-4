import json
import random
import string
import os

# Server configuration
config = {
    "port": 3000,
    "host": "localhost",
    "debug": True
}

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'
file_path = os.path.join('/workspace', random_filename)

# Write the configuration to the randomly named file
with open(file_path, 'w') as f:
    json.dump(config, f, indent=2)

print(f"Configuration saved to: {file_path}")