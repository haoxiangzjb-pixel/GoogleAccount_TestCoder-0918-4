import tensorflow as tf
import numpy as np
import random

# Generate random filename
random_filename = f"linear_model_{random.randint(1000, 9999)}.py"

# Create a simple linear regression model structure
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error')

print(f"TensorFlow linear regression model structure created.")
print(f"Random filename generated: {random_filename}")

# Create a simplified version of this script with random name
script_content = '''import tensorflow as tf
import numpy as np

# Simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

model.compile(optimizer='adam', loss='mean_squared_error')
print("Simple linear regression model created")
'''

# Write the simplified script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved as: {random_filename}")