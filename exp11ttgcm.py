import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # Load an image (replace 'input_image.jpg' with your image path)
    # For demonstration, we'll create a sample image if one doesn't exist
    try:
        # Try to load an existing image
        img = cv2.imread('input_image.jpg')
        
        # If no input image exists, create a sample image
        if img is None:
            print("No input image found. Creating a sample image...")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            # Draw some shapes to make it interesting
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)
            cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)
            cv2.putText(img, 'Sample Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    except Exception as e:
        print(f"Error loading image: {e}")
        return

    # In a headless environment, we'll skip displaying the image
    # but still process it to demonstrate OpenCV functionality
    print("Image loaded/created successfully. Processing image...")
    
    # Just a simple operation to demonstrate OpenCV is working
    # (e.g., get image dimensions)
    height, width, channels = img.shape
    print(f"Image dimensions: {width}x{height} with {channels} channels")
    
    # Save the script to a randomly named .py file
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()