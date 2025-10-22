import tensorflow as tf
import numpy as np
import random
import string

# Generate random filename
def generate_random_filename():
    chars = string.ascii_letters + string.digits
    filename = ''.join(random.choice(chars) for _ in range(10)) + '.py'
    return filename

# Generate some sample data for linear regression
X = np.random.randn(50, 1).astype(np.float32)  # Smaller dataset
y = 2 * X + 1 + 0.1 * np.random.randn(50, 1).astype(np.float32)  # y = 2x + 1 + noise

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

# Train the model with fewer epochs
print("Training the model...")
history = model.fit(X, y, epochs=10, verbose=1)  # Fewer epochs

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Create the content for the randomly named file
script_content = '''import tensorflow as tf
import numpy as np

# Generate sample data
X = np.random.randn(50, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(50, 1).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=10, verbose=0)

print(f"Model trained successfully! Final loss: {history.history['loss'][-1]:.4f}")

# Example prediction
sample_input = np.array([[1.0]])
prediction = model.predict(sample_input)
print(f"Prediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")
'''

# Generate random filename and save the script
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved to: {random_filename}")