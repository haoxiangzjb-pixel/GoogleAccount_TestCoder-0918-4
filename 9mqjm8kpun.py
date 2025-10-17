#!/usr/bin/env python3
"""
PostgreSQL connection script using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - you may need to adjust these based on your setup
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'postgres'),
            'user': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'password'),
            'port': os.getenv('DB_PORT', '5432')
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        print("PostgreSQL connection closed.")
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False


def connect_to_postgresql_with_url():
    """
    Connect to PostgreSQL using a connection URL
    """
    try:
        # You can also connect using a connection string/URL
        connection_url = os.getenv('DATABASE_URL', 'postgresql://postgres:password@localhost:5432/postgres')
        
        conn = psycopg2.connect(connection_url)
        
        print("Successfully connected to PostgreSQL database using URL!")
        
        cursor = conn.cursor()
        cursor.execute('SELECT current_database();')
        db_name = cursor.fetchone()
        print(f"Connected to database: {db_name[0]}")
        
        cursor.close()
        conn.close()
        
        print("PostgreSQL connection closed.")
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False


if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    
    # Method 1: Using connection parameters
    print("\n--- Method 1: Connection Parameters ---")
    connect_to_postgresql()
    
    # Method 2: Using connection URL
    print("\n--- Method 2: Connection URL ---")
    connect_to_postgresql_with_url()