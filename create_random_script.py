import cv2
import numpy as np
import random
import string
import os

def create_opencv_script():
    # Create the content of the OpenCV script
    script_content = '''import cv2
import numpy as np

# Load an image
img = cv2.imread('test_image.jpg')

if img is not None:
    print("Image loaded successfully")
    
    # Display the image (if in non-headless environment)
    try:
        cv2.imshow('Loaded Image', img)
        print("Press any key on the image window to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except:
        print("Could not display image (likely in headless environment)")
    
    # Generate a random filename
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")
else:
    print("Could not load image")
'''
    
    # Generate a random filename for the Python script
    random_script_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"OpenCV script created with random name: {random_script_name}")

if __name__ == "__main__":
    create_opencv_script()