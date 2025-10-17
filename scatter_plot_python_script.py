# Since R was not available in the environment, this script uses Python to create a scatter plot
# and save it to a file with a random name, as requested.
import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random filename for the output PDF
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
output_filename = f"scatter_plot_{random_string}.pdf"

# Create some sample data for the scatter plot
np.random.seed(42)  # For reproducibility
x = np.random.randn(100)
y = np.random.randn(100)

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y, c='blue', alpha=0.6)
plt.title('Scatter Plot')
plt.xlabel('X-axis')
plt.ylabel('Y-axis')
plt.grid(True)

# Save the plot to the PDF file
plt.savefig(output_filename)
plt.close()

print(f"Scatter plot saved to: {output_filename}")