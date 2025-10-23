import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a copy with a random filename.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Display the image
    cv2.imshow('Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename(".py")
    
    # Save this script with the random name
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a processed version.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save a copy of the image with a random name
    random_img_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    cv2.imwrite(random_img_name, img)
    print(f"Saved processed image as: {random_img_name}")

if __name__ == "__main__":
    # You can change this path to any image file you have
    image_path = "sample_image.jpg"  # Replace with your image path
    
    if os.path.exists(image_path):
        load_and_display_image(image_path)
    else:
        print(f"Image file {image_path} does not exist. Please provide a valid image path.")
'''
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Saved new Python script as: {random_script_name}")
    
    # Also save a copy of the original image with a random name
    random_img_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    cv2.imwrite(random_img_name, img)
    print(f"Saved image copy as: {random_img_name}")
    
    return random_script_name

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple image if one doesn't exist
    sample_img_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_img_path):
        # Create a simple colored image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue, Green, Red
        
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
        cv2.putText(sample_img, 'Sample Image', (60, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        
        cv2.imwrite(sample_img_path, sample_img)
        print(f"Created sample image: {sample_img_path}")
    
    # Load and display the image
    if os.path.exists(sample_img_path):
        load_and_display_image(sample_img_path)
    else:
        print(f"Image file {sample_img_path} does not exist. Please provide a valid image path.")