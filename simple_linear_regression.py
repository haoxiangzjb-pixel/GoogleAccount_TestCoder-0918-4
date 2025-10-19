import tensorflow as tf
import numpy as np
import random

# Generate random filename
random_filename = f"linear_model_{random.randint(1000, 9999)}.py"

# Generate simple synthetic data for linear regression: y = 2x + 1
num_samples = 100
X = np.random.randn(num_samples, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Build a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error')

# Train the model for fewer epochs
print("Training the model...")
model.fit(X, y, epochs=10, verbose=0)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

# Save the trained model
model.save("simple_linear_model")

# Create a simplified version of this script with random name
script_content = '''import tensorflow as tf
import numpy as np
import random

# Generate simple synthetic data for linear regression: y = 2x + 1
num_samples = 100
X = np.random.randn(num_samples, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Build a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error')

# Train the model for fewer epochs
print("Training the model...")
model.fit(X, y, epochs=10, verbose=0)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {{weights[0][0]:.4f}}")
print(f"Learned bias: {{bias[0]:.4f}}")

# Save the trained model
model.save("simple_linear_model")
'''

# Write the simplified script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved as: {random_filename}")