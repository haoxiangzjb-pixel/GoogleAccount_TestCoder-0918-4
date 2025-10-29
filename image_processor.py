import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.jpg"

def generate_random_py_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image if no image exists
    sample_image_path = "sample_image.jpg"
    if not os.path.exists(sample_image_path):
        # Create a simple colored image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue, Green, Red
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load an image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Skip displaying in headless environment
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename for the image
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save image.")
    
    # Create a random .py file as requested
    random_py_filename = generate_random_py_filename()
    
    # Create the Python script content that loads and displays an image
    py_content = f'''import cv2
import numpy as np
import os
import random
import string

def main():
    # Load an image
    image = cv2.imread("{random_filename}")
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Loaded image with shape: {{image.shape}}")
    
    # Try to display the image (will fail in headless environment)
    try:
        cv2.imshow('Image from randomly named script', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    except cv2.error as e:
        print(f"Could not display image (headless environment): {{e}}")
    
    print("Image processing completed in randomly named .py file.")

if __name__ == "__main__":
    main()
'''
    
    # Write the content to the random .py file
    with open(random_py_filename, 'w') as f:
        f.write(py_content)
    
    print(f"Created randomly named Python script: {random_py_filename}")

if __name__ == "__main__":
    main()