import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image for demonstration (since we don't know if user has a specific image)
    # This creates a simple colored image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'OpenCV Demo', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Check if we're in a headless environment before trying to display
    try:
        # Attempt to create a window to see if GUI is available
        cv2.imshow('test', sample_image)
        cv2.waitKey(1)
        cv2.destroyWindow('test')
        
        # If we get here, GUI is available
        print("GUI environment detected. Displaying image...")
        cv2.imshow('Sample Image', sample_image)
        print("Displaying image. Press any key to close the window and continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        # No GUI available, skip display
        print("Headless environment detected. Skipping image display...")
        print("Image would be displayed in a GUI environment.")
    
    # Save the image to a file (not the Python script, but the image itself)
    random_image_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.png'
    cv2.imwrite(random_image_name, sample_image)
    print(f"Sample image saved as: {random_image_name}")
    
    # Now, let's create a copy of this script with a random name
    random_script_name = generate_random_filename()
    
    # Read this script's content
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write to a new file with random name
    with open(random_script_name, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Python script saved as: {random_script_name}")

if __name__ == "__main__":
    main()