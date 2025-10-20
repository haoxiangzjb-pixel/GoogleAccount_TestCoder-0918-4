import cv2
import numpy as np
import os
import random
import string

def is_headless():
    """Check if running in a headless environment"""
    try:
        # Try to access display
        import tkinter
        tk = tkinter.Tk()
        tk.withdraw()
        tk.destroy()
        return False
    except:
        return True

def load_process_and_save_image(image_path):
    """
    Load an image, display it (if not headless), and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image only if not in headless environment
    if not is_headless():
        cv2.imshow('Loaded Image', img)
        print("Displaying image. Press any key to close the window and continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    else:
        print("Running in headless environment, skipping image display...")
    
    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"random_image_{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_path, img)
    
    if success:
        print(f"Image saved successfully as {output_path}")
    else:
        print(f"Failed to save image as {output_path}")

def create_sample_image():
    """
    Create a sample image if no image exists in the workspace
    """
    # Create a sample image with a simple pattern
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    
    # Draw some shapes to make it interesting
    cv2.rectangle(sample_img, (50, 50), (250, 100), (255, 0, 0), -1)  # Blue rectangle
    cv2.circle(sample_img, (150, 200), 50, (0, 255, 0), -1)  # Green circle
    cv2.putText(sample_img, 'OpenCV Sample', (70, 270), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 0, 255), 2)
    
    # Save the sample image
    cv2.imwrite('sample_image.jpg', sample_img)
    print("Created a sample image: sample_image.jpg")
    return 'sample_image.jpg'

if __name__ == "__main__":
    # Check if there's an image in the workspace, if not create one
    image_files = [f for f in os.listdir('.') if f.lower().endswith(('.png', '.jpg', '.jpeg', '.bmp', '.tiff'))]
    
    if not image_files:
        print("No image files found in the workspace. Creating a sample image...")
        image_path = create_sample_image()
    else:
        image_path = image_files[0]  # Use the first image found
        print(f"Found image: {image_path}")
    
    # Process the image
    load_process_and_save_image(image_path)