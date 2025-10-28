import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Create the model
def create_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])
    return model

# Generate training data
X_train, y_train = generate_data(1000)
X_test, y_test = generate_data(200)

# Create and train the model
model = create_model()
print("Training the linear regression model...")
history = model.fit(X_train, y_train, epochs=50, validation_split=0.2, verbose=1)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss}")
print(f"Test MAE: {test_mae}")

# Show some predictions
print("\nSample predictions:")
predictions = model.predict(X_test[:5])
for i in range(5):
    print(f"Input: {X_test[i][0]:.2f}, Predicted: {predictions[i][0]:.2f}, Actual: {y_test[i][0]:.2f}")

# Save the model
model_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.h5'
model.save(model_name)
print(f"\nModel saved as {model_name}")

# Print model summary
print("\nModel Summary:")
model.summary()