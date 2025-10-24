import pymongo
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally on default port)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create a random database name
db_name = "test_db_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
db = client[db_name]

# Create a random collection name
collection_name = "test_collection_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
collection = db[collection_name]

# Create a document to insert with random data
document = {
    "name": "Test Document",
    "value": random.randint(1, 100),
    "description": "This is a randomly generated test document",
    "timestamp": pymongo.MongoClient().server_info()['localTime'] if 'localTime' in pymongo.MongoClient().server_info() else None
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")
print(f"Database: {db_name}")
print(f"Collection: {collection_name}")

# Verify the document was inserted
retrieved_doc = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_doc}")

# Close the connection
client.close()