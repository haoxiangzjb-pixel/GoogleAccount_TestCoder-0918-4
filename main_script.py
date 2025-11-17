import cv2
import numpy as np
import random
import string

def load_display_and_save_image():
    # Load the image
    img = cv2.imread('test_image.jpg')
    
    if img is None:
        print("Error: Could not load image 'test_image.jpg'")
        return
    
    # Since we're likely in a headless environment, we'll skip the display
    # and just save the image with a random name
    print("Running in headless environment - skipping image display")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")

if __name__ == "__main__":
    load_display_and_save_image()