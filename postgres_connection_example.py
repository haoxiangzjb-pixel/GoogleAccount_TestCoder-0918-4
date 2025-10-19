import psycopg2
from psycopg2 import sql

# Database connection parameters
DB_CONFIG = {
    'dbname': 'your_database_name',
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',  # or your database host
    'port': '5432'        # or your database port
}

def connect_to_postgres():
    """
    Establish a connection to the PostgreSQL database.
    
    Returns:
        connection: A psycopg2 connection object if successful, None otherwise
    """
    try:
        # Create connection using the configuration
        connection = psycopg2.connect(**DB_CONFIG)
        print("Successfully connected to PostgreSQL!")
        return connection
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def execute_query(connection, query):
    """
    Execute a SELECT query on the database.
    
    Args:
        connection: A psycopg2 connection object
        query: SQL query string to execute
        
    Returns:
        results: List of tuples containing query results, or None if error
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        results = cursor.fetchall()
        cursor.close()
        return results
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        return None

def execute_non_query(connection, query):
    """
    Execute a non-SELECT query (INSERT, UPDATE, DELETE) on the database.
    
    Args:
        connection: A psycopg2 connection object
        query: SQL query string to execute
        
    Returns:
        success: Boolean indicating if the operation was successful
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        connection.commit()
        cursor.close()
        return True
    except psycopg2.Error as e:
        print(f"Error executing non-query: {e}")
        connection.rollback()
        return False

def main():
    # Connect to the database
    conn = connect_to_postgres()
    
    if conn:
        # Example SELECT query
        select_query = "SELECT version();"
        results = execute_query(conn, select_query)
        if results:
            print("Query result:", results[0][0])
        
        # Close the connection when done
        conn.close()
        print("Connection closed.")

if __name__ == "__main__":
    main()