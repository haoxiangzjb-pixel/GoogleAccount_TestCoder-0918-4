import cv2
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
