import random
import string
import os

# Generate a random filename for the Python script
random_script_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"
random_script_path = f"/workspace/{random_script_name}"

# Content for the random Python script using OpenCV
script_content = '''import cv2
import numpy as np
import random as rnd
import string

# Create a dummy colorful image
height, width = 300, 300
image = np.zeros((height, width, 3), dtype=np.uint8)

# Fill the image with some color pattern
for i in range(height):
    for j in range(width):
        image[i, j] = [i % 256, j % 256, (i+j) % 256]

print("OpenCV script executed successfully!")
print(f"Image shape: {image.shape}")

# Generate a random filename for the image
img_random_name = ''.join(rnd.choices(string.ascii_lowercase + string.digits, k=10))
img_random_filename = f"{img_random_name}.jpg"

# Save the image with the random filename
cv2.imwrite(img_random_filename, image)
print(f"Image saved as: {img_random_filename}")
'''

# Write the content to the randomly named Python script
with open(random_script_path, 'w') as f:
    f.write(script_content)

print(f"Random Python script created: {random_script_name}")
print("Content of the script:")
print(script_content)