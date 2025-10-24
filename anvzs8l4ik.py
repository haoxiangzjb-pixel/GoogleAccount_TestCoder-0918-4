import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or connect to a database
db = client['sample_database']

# Create or connect to a collection
collection = db['sample_collection']

# Create a document to insert
document = {
    'name': 'John Doe',
    'age': 30,
    'email': 'john.doe@example.com',
    'city': 'New York',
    'created_at': '2025-10-24'
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f'Document inserted with ID: {result.inserted_id}')

# Close the connection
client.close()
