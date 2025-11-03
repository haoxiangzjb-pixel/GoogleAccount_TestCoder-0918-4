import cv2
import numpy as np
import random
import string

def create_and_save_image():
    # Create a dummy colorful image
    height, width = 300, 300
    image = np.zeros((height, width, 3), dtype=np.uint8)

    # Fill the image with some color pattern
    for i in range(height):
        for j in range(width):
            image[i, j] = [i % 256, j % 256, (i+j) % 256]

    print("Image created successfully!")
    print(f"Image shape: {image.shape}")

    # Generate a random filename for the image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"

    # Save the image with the random filename
    cv2.imwrite(random_filename, image)
    print(f"Image saved as: {random_filename}")
    
    return random_filename

if __name__ == "__main__":
    create_and_save_image()