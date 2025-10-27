#!/usr/bin/env python3
"""
Script to save the PyMongo script with a random filename.
"""

import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Content of the PyMongo script
    pymongo_script_content = '''#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection.
This script connects to a MongoDB instance and inserts a sample document.
"""

from pymongo import MongoClient
import random
import string

def generate_random_collection_name():
    """Generate a random collection name."""
    return 'collection_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    Note: This assumes MongoDB is running locally on default port 27017.
    For production use, you should use proper connection string and error handling.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/use a test database
        db = client['test_database']
        
        # Generate a random collection name
        collection_name = generate_random_collection_name()
        collection = db[collection_name]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": f"john{random.randint(1000, 9999)}@example.com",
            "age": random.randint(18, 65),
            "city": random.choice(["New York", "Los Angeles", "Chicago", "Houston", "Phoenix"]),
            "timestamp": "2023-01-01T00:00:00Z"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Collection name: {collection_name}")
        print(f"Database: {db.name}")
        print(f"Document inserted: {sample_document}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    print("Running PyMongo insert script...")
    insert_document()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Write the PyMongo script to the randomly named file
    with open(random_filepath, 'w') as f:
        f.write(pymongo_script_content)
    
    print(f"PyMongo script saved to randomly named file: {random_filename}")
    print(f"File path: {random_filepath}")

if __name__ == "__main__":
    main()