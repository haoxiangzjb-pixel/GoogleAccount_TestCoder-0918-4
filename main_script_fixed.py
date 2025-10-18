import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image from the given path and display it
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Get the current script content
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image from the given path and display it
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Get the current script content
    script_content = # This would be recursive, so we handle it differently
    pass

if __name__ == "__main__":
    # Load and display the test image
    load_and_display_image('test_image.jpg')
    
    # Save this script to a randomly named .py file
    save_script_to_random_file()
'''
    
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
    # Load and display the test image
    load_and_display_image('test_image.jpg')
    
    # Save this script to a randomly named .py file
    save_script_to_random_file()