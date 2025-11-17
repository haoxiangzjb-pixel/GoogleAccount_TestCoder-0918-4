import cv2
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
    random_filename = f"{{random_name}}.jpg"
    
    # Save the image with the random filename
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")
else:
    print("Could not load image")
