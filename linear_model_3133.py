import tensorflow as tf
import numpy as np

# Simple linear regression model structure
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

print("Simple linear regression model created")
