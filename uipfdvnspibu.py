#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_collection_name():
    """Generate a random collection name"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create or access a database
    db = client['test_database']
    
    # Generate a random collection name
    collection_name = generate_random_collection_name()
    collection = db[collection_name]
    
    # Create a sample document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "city": "New York",
        "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Collection name: {collection_name}")
    print(f"Database name: {db.name}")
    print(f"Document inserted: {document}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    try:
        insert_document()
        print("Document insertion completed successfully!")
    except Exception as e:
        print(f"An error occurred: {e}")
        print("Make sure MongoDB is running on your system.")