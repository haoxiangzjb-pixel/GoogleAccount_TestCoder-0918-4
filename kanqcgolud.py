import psycopg2
import random
import string

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Connected to PostgreSQL database successfully!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Example: Execute a simple query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

if __name__ == "__main__":
    # Example usage (you would replace these with actual values)
    HOST = "localhost"  # Replace with your host
    DATABASE = "your_database"  # Replace with your database name
    USER = "your_username"  # Replace with your username
    PASSWORD = "your_password"  # Replace with your password
    PORT = 5432  # Default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL...")
    connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)