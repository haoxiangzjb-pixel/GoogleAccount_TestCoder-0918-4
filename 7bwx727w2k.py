import redis
import random
import string

# Create a Redis connection
# By default, this connects to localhost:6379
redis_client = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)

# Generate a random key name
random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))

# Set a value for the key
random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=15))

try:
    # Set the key-value pair in Redis
    redis_client.set(random_key, random_value)
    print(f"Successfully set key '{random_key}' with value '{random_value}' in Redis")
    
    # Verify the value was set by retrieving it
    retrieved_value = redis_client.get(random_key)
    print(f"Retrieved value for key '{random_key}': {retrieved_value}")
    
except redis.ConnectionError:
    print("Could not connect to Redis server. Please make sure Redis is running.")
except Exception as e:
    print(f"An error occurred: {e}")