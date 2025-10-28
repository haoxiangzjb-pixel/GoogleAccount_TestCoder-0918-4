import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def load_display_save_image(image_path=None):
    """
    Load an image, display it, and save this script with a random name.
    If no image is provided, create a simple test image.
    """
    # If no image path provided, create a simple test image
    if image_path is None:
        # Create a simple test image (300x300 with a colored rectangle)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
        cv2.putText(img, 'Test Image', (90, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Created a test image since no image path was provided.")
    else:
        # Load the provided image
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            # Create a test image instead
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            img[:] = [255, 100, 50]
            cv2.putText(img, 'Load Failed', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Image', img)
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
    
    # Read the current script's content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename and save this script
    random_filename = generate_random_filename('.py')
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # Example usage - you can specify an image path or leave it as None for a test image
    load_display_save_image()  # Pass an image path as argument if you have one