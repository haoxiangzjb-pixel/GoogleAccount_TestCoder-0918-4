import random
from pymongo import MongoClient

# Connect to MongoDB (assumes a local instance or adjust the URI)
client = MongoClient('mongodb://localhost:27017/')

# Access a database (creates it if it doesn't exist)
db = client['sample_database']

# Access a collection (creates it if it doesn't exist)
collection = db['sample_collection']

# Create a document to insert
document = {
    "name": "Jane Smith",
    "age": 25,
    "city": "San Francisco",
    "random_id": random.randint(1000, 9999)  # Add a random element
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection (optional, as it's usually handled by the application lifecycle)
client.close()
