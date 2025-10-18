#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into a MongoDB collection.
"""

from pymongo import MongoClient
import random
import string

def generate_random_string(length=10):
    """Generate a random string of specified length."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=length))

def main():
    # Connect to MongoDB (assuming it's running locally on default port 27017)
    # In a real application, you would use your actual MongoDB connection string
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client['test_database']
        
        # Create/access collection
        collection = db['test_collection']
        
        # Create a document to insert
        document = {
            'name': f'User_{generate_random_string(8)}',
            'email': f'{generate_random_string(6)}@example.com',
            'age': random.randint(18, 80),
            'created_at': generate_random_string(10),  # In a real app, use datetime
            'status': random.choice(['active', 'inactive', 'pending'])
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")
        print("Make sure MongoDB is running and accessible.")

if __name__ == "__main__":
    main()