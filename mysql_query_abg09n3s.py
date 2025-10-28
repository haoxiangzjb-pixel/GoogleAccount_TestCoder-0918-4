import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file if present
load_dotenv()

def execute_select_query():
    """
    Executes a SELECT query on a MySQL database
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # You can either set these as environment variables or update the values directly
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database_name')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            
            # Execute the SELECT query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            print(f"Number of records: {len(records)}")
            
            # Print the records
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close cursor and connection
        if cursor is not None:
            cursor.close()
        if connection is not None and connection.is_connected():
            connection.close()
            print("MySQL connection is closed")

def execute_custom_query(query, params=None):
    """
    Executes a custom SELECT query on a MySQL database
    
    Args:
        query (str): The SQL query to execute
        params (tuple, optional): Parameters for the query
    
    Returns:
        list: The result of the query
    """
    connection = None
    cursor = None
    results = []
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database_name')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            if params:
                cursor.execute(query, params)
            else:
                cursor.execute(query)
            
            results = cursor.fetchall()
            column_names = [desc[0] for desc in cursor.description]
            
            print(f"Query executed successfully: {query}")
            print(f"Columns: {column_names}")
            print(f"Results: {len(results)} rows")
            
    except Error as e:
        print(f"Error while executing query: {e}")
        
    finally:
        if cursor is not None:
            cursor.close()
        if connection is not None and connection.is_connected():
            connection.close()
            
    return results

if __name__ == "__main__":
    print("MySQL SELECT Query Executor")
    print("-" * 30)
    
    # Execute the default query
    execute_select_query()
    
    print("\n" + "-" * 30)
    print("Example of custom query execution:")
    
    # Example of executing a custom query
    custom_results = execute_custom_query("SELECT VERSION();")
    print(f"MySQL version: {custom_results[0][0] if custom_results else 'N/A'}")