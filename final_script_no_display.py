import cv2
import numpy as np
import random
import string

def load_and_display_image(image_path):
    """
    Load an image from the given path
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Since we can't display the image in this environment, we'll skip the display
    # and just save the image to a new file with a random name
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"{random_name}.jpg"
    cv2.imwrite(output_path, image)
    print(f"Image saved as: {output_path}")
    
    return output_path

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Read the current script and write it to the new file
    with open(__file__, 'r') as f:
        current_script = f.read()
    
    with open(random_filename, 'w') as f:
        f.write(current_script)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # Load the test image
    load_and_display_image('test_image.jpg')
    
    # Save this script to a randomly named .py file
    save_script_to_random_file()