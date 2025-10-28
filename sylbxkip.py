import pymongo
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["test_database"]

# Create or connect to a collection
collection = db["test_collection"]

# Generate a random document to insert
random_document = {
    "name": "Test Document",
    "value": random.randint(1, 100),
    "description": "This is a randomly generated document",
    "timestamp": "2023-01-01T00:00:00Z",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
}

# Insert the document into the collection
result = collection.insert_one(random_document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the document was inserted by finding it
found_document = collection.find_one({"_id": result.inserted_id})
print(f"Inserted document: {found_document}")

# Close the connection
client.close()