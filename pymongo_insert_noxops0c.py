#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
"""

from pymongo import MongoClient
import datetime
import random
import string

def generate_random_document():
    """Generate a document with random data to insert."""
    # Generate a random string for the name field
    random_name = ''.join(random.choices(string.ascii_letters, k=10))
    
    # Create a sample document
    document = {
        "name": random_name,
        "timestamp": datetime.datetime.utcnow(),
        "value": random.randint(1, 100),
        "description": f"Random document inserted at {datetime.datetime.now()}",
        "category": "sample_data"
    }
    return document

def insert_document():
    """Connect to MongoDB and insert a document."""
    # Connect to MongoDB (assuming default local installation)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Access a database (it will be created if it doesn't exist)
        db = client['sample_database']
        
        # Access a collection (it will be created if it doesn't exist)
        collection = db['sample_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()