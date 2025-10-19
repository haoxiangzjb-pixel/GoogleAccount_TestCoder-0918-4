import cv2
import numpy as np
import os
import random
import string

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display it, and save it with a random filename
    """
    # Try to load an existing image or create a sample one if it doesn't exist
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
        print(f"Loaded existing image: {image_path}")
    else:
        # Create a sample image if the specified path doesn't exist
        print(f"Image {image_path} not found. Creating a sample image...")
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        # Draw some shapes to make it interesting
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
        cv2.circle(image, (150, 150), 50, (255, 0, 0), -1)
        cv2.putText(image, 'Sample Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)

    if image is None:
        print(f"Could not load image from {image_path}")
        return

    # Check if we're in a headless environment by checking for display
    display = os.getenv('DISPLAY')
    if display:
        # We have a display, try to show the image
        try:
            cv2.imshow('Image', image)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Continuing with saving the image...")
    else:
        print("Running in headless environment (no display available), skipping image display...")
        print("Continuing with saving the image...")

    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    load_display_save_image()