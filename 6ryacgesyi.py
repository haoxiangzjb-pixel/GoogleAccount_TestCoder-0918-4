import cv2
import numpy as np
import random
import string

def process_image():
    # Create a sample image
    img = np.zeros((300, 400, 3), dtype=np.uint8)
    img[:] = [200, 100, 255]  # Light purple background
    
    # Draw some shapes
    cv2.rectangle(img, (50, 50), (150, 150), (0, 255, 0), -1)  # Green square
    cv2.circle(img, (250, 100), 50, (0, 0, 255), -1)  # Red circle
    cv2.putText(img, 'OpenCV Image', (50, 250), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Generate a random filename for the image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    image_filename = f"{random_name}.jpg"
    
    # Save the image
    success = cv2.imwrite(image_filename, img)
    if success:
        print(f"Image saved as {image_filename}")
    else:
        print("Failed to save image")
    
    # Load and display the image
    loaded_img = cv2.imread(image_filename)
    if loaded_img is not None:
        print(f"Loaded image {image_filename} with shape {loaded_img.shape}")
        # In a headless environment, we'll just skip the display
        print("Image processing completed successfully!")
    else:
        print(f"Failed to load image {image_filename}")

if __name__ == "__main__":
    process_image()
