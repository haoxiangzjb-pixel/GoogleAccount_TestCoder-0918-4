import cv2
import numpy as np
import random
import string
import os

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display it, and save it with a random filename
    """
    # Try to load the image
    img = cv2.imread(image_path)
    
    # If the specified image doesn't exist, create a sample image
    if img is None:
        print(f"Image {image_path} not found. Creating a sample image...")
        # Create a sample image with a colored rectangle and text
        img = np.zeros((400, 600, 3), dtype=np.uint8)
        img[:] = [255, 200, 150]  # Light blue background
        
        # Draw some shapes to make it more interesting
        cv2.rectangle(img, (50, 50), (200, 150), (0, 255, 0), -1)  # Green rectangle
        cv2.circle(img, (300, 100), 50, (0, 0, 255), -1)  # Red circle
        cv2.putText(img, 'Sample Image', (50, 200), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    
    # Skip displaying in headless environment
    print("Running in headless environment, skipping image display...")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved as {output_filename}")
    else:
        print("Failed to save image")
    
    return output_filename

if __name__ == "__main__":
    # Run the function
    saved_filename = load_display_save_image()
    print(f"Script completed. Image saved as: {saved_filename}")