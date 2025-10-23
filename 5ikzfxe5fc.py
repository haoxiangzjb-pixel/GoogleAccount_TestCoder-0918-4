import cv2
import numpy as np
import random
import string
import os

def process_image(image_path):
    """
    Load an image using OpenCV and save a processed version.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Instead of displaying, we'll just save a processed version
    # For example, convert to grayscale and save
    gray_img = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    
    # Save with a random name
    random_img_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    cv2.imwrite(random_img_name, gray_img)
    print(f"Saved processed image as: {random_img_name}")

if __name__ == "__main__":
    # You can change this path to any image file you have
    image_path = "sample_image.jpg"  # Replace with your image path
    
    if os.path.exists(image_path):
        process_image(image_path)
    else:
        print(f"Image file {image_path} does not exist. Please provide a valid image path.")
