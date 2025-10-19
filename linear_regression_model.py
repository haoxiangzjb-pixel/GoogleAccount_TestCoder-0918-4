import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)
np.random.seed(random_seed)
tf.random.set_seed(random_seed)

# Generate random filename for this script
random_filename = f"linear_model_{random.randint(1000, 9999)}.py"

# Generate synthetic data for linear regression: y = 2x + 1 + noise
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Split the data into training and testing sets
split_idx = int(0.8 * num_samples)
X_train, X_test = X[:split_idx], X[split_idx:]
y_train, y_test = y[:split_idx], y[split_idx:]

# Build the linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='sgd',  # Stochastic Gradient Descent
    loss='mean_squared_error',
    metrics=['mae']  # Mean Absolute Error
)

# Train the model
print("Training the model...")
history = model.fit(
    X_train, y_train,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=0
)

# Evaluate the model
print("Evaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")
print(f"True weight: 2.0, True bias: 1.0")

# Make predictions
predictions = model.predict(X_test[:5])
print("\nFirst 5 predictions vs actual values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.4f}, Predicted: {predictions[i][0]:.4f}, Actual: {y_test[i][0]:.4f}")

# Save the trained model
model_save_path = "trained_linear_model"
model.save(model_save_path)
print(f"\nModel saved to {model_save_path}")

# Create a randomly named copy of this script
script_content = '''import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)
np.random.seed(random_seed)
tf.random.set_seed(random_seed)

# Generate synthetic data for linear regression: y = 2x + 1 + noise
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Split the data into training and testing sets
split_idx = int(0.8 * num_samples)
X_train, X_test = X[:split_idx], X[split_idx:]
y_train, y_test = y[:split_idx], y[split_idx:]

# Build the linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='sgd',  # Stochastic Gradient Descent
    loss='mean_squared_error',
    metrics=['mae']  # Mean Absolute Error
)

# Train the model
print("Training the model...")
history = model.fit(
    X_train, y_train,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=0
)

# Evaluate the model
print("Evaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")
print(f"True weight: 2.0, True bias: 1.0")

# Make predictions
predictions = model.predict(X_test[:5])
print("\\nFirst 5 predictions vs actual values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.4f}, Predicted: {predictions[i][0]:.4f}, Actual: {y_test[i][0]:.4f}")

# Save the trained model
model_save_path = "trained_linear_model"
model.save(model_save_path)
print(f"\\nModel saved to {model_save_path}")
'''

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"\\nTensorFlow linear regression script saved as: {random_filename}")