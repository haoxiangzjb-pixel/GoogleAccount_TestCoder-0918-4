import cv2
import numpy as np
import os
import random
import string

def main():
    # Load an image
    image = cv2.imread("4p993p4pnk.jpg")
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Try to display the image (will fail in headless environment)
    try:
        cv2.imshow('Image from randomly named script', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    except cv2.error as e:
        print(f"Could not display image (headless environment): {e}")
    
    print("Image processing completed in randomly named .py file.")

if __name__ == "__main__":
    main()
