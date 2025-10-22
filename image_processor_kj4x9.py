import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Create a sample image (since we don't know if there are images in the workspace)
    # We'll create a simple colored image with shapes
    height, width = 400, 600
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Add some colored rectangles and text to make it interesting
    cv2.rectangle(image, (50, 50), (200, 150), (255, 0, 0), -1)  # Blue rectangle
    cv2.rectangle(image, (250, 50), (400, 150), (0, 255, 0), -1)  # Green rectangle
    cv2.rectangle(image, (150, 200), (350, 300), (0, 0, 255), -1)  # Red rectangle
    cv2.putText(image, 'OpenCV Image Processing', (100, 350), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Generated Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for saving
    output_filename = generate_random_filename(".jpg")
    print(f"Saving image as: {output_filename}")
    
    # Save the image
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image successfully saved as {output_filename}")
    else:
        print("Error: Could not save the image")
    
    # Also try to load and display the saved image to verify
    if os.path.exists(output_filename):
        loaded_image = cv2.imread(output_filename)
        if loaded_image is not None:
            cv2.imshow('Loaded Image', loaded_image)
            print("Loaded and displaying saved image. Press any key to exit...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        else:
            print("Error: Could not load the saved image")

if __name__ == "__main__":
    main()