import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Generate training data
X_train, y_train = generate_data(1000)

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Generate test data to evaluate the model
X_test, y_test = generate_data(100)
test_loss = model.evaluate(X_test, y_test, verbose=0)
print(f"Test loss: {test_loss:.4f}")

# Print model summary
print("\nModel Summary:")
model.summary()

# Print the learned weights (should be close to [2, 1] for our equation y = 2x + 1)
weights = model.get_weights()
print(f"\nLearned weights: {weights[0][0][0]:.3f}")
print(f"Learned bias: {weights[1][0]:.3f}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("\nModel saved as 'linear_regression_trained_model.h5'")