import cv2
import numpy as np
import random
import string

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
    
    # Save the image to a new file with a random name
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"{random_name}.jpg"
    cv2.imwrite(output_path, image)
    print(f"Image saved as: {output_path}")
    
    return output_path

if __name__ == "__main__":
    # Load and display the test image
    load_and_display_image('test_image.jpg')