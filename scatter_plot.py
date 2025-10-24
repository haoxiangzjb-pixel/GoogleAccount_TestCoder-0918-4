import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
np.random.seed(123)  # for reproducibility
x = np.random.randn(100)
y = np.random.randn(100)

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y, c='blue', alpha=0.7)
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')

# Generate random filename
random_filename = '27ldj2wwfm.png'  # Using the random name we generated

# Save the plot to a file
plt.savefig(random_filename, dpi=300, bbox_inches='tight')
plt.show()

print(f"Scatter plot saved to {random_filename}")