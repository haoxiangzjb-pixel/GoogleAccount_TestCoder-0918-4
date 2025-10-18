import cv2
import numpy as np

# Create a simple test image (300x300 pixels with a colored rectangle)
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[50:250, 50:250] = [255, 100, 0]  # Blue-green rectangle
cv2.putText(image, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the test image
cv2.imwrite('test_image.jpg', image)
print("Test image created: test_image.jpg")