import cv2
import numpy as np
import random
import string

# Create a dummy colorful image
height, width = 300, 300
image = np.zeros((height, width, 3), dtype=np.uint8)

# Fill the image with some color pattern
for i in range(height):
    for j in range(width):
        image[i, j] = [i % 256, j % 256, (i+j) % 256]

print("Image created successfully!")
print(f"Image shape: {image.shape}")

# Generate a random filename with .py extension as requested
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
random_filename = f"{random_name}.py"

# Save the image data to a file with .py extension (this is unusual but technically possible)
# We'll save it as a numpy array in a Python file format
with open(random_filename, 'wb') as f:
    np.save(f, image)

print(f"Image data saved as Python file: {random_filename}")

# To verify, we can load it back
with open(random_filename, 'rb') as f:
    loaded_image = np.load(f)
    
print(f"Loaded image shape: {loaded_image.shape}")
print("Successfully saved image data to a randomly named .py file as requested!")