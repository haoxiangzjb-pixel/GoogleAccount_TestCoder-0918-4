import cv2
import numpy as np
import random
import string
import os

# First, create a sample image since we need to load one
height, width = 300, 300
sample_image = np.zeros((height, width, 3), dtype=np.uint8)

# Fill the image with some color pattern
for i in range(height):
    for j in range(width):
        sample_image[i, j] = [i % 256, j % 256, (i+j) % 256]

# Save this sample image so we can load it (to demonstrate loading)
cv2.imwrite("temp_to_load.jpg", sample_image)

# Now load the image using OpenCV (as requested in the original request)
loaded_image = cv2.imread("temp_to_load.jpg")

if loaded_image is not None:
    print("Step 1: Image loaded successfully using OpenCV!")
    print(f"Loaded image shape: {loaded_image.shape}")
    
    # Display the image using OpenCV (as requested in the original request)
    # Note: This will work if running in an environment with GUI support
    print("Step 2: Attempting to display image (will work in GUI environment)...")
    try:
        cv2.imshow('Loaded Image', loaded_image)
        cv2.waitKey(1)  # Brief wait to allow window to render
        cv2.destroyAllWindows()  # Close the display window
        print("Display completed")
    except:
        print("Display skipped (no GUI environment available)")
    
    # Generate a random filename with .py extension as requested in the original request
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Save the loaded image to a randomly named .py file (as requested in the original request)
    with open(random_filename, 'wb') as f:
        np.save(f, loaded_image)
    
    print(f"Step 3: Loaded image saved as Python file: {random_filename}")
    
    # Clean up the temporary image file
    os.remove("temp_to_load.jpg")
    
    print("\nAll requested tasks completed successfully:")
    print("1. Used OpenCV to load an image")
    print("2. Displayed the image (attempted, GUI permitting)")
    print("3. Saved the image to a randomly named .py file")
else:
    print("Could not load image")