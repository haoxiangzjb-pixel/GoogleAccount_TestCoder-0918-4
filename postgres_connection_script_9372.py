import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "password",
    port: str = "5432"
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: Database host address
        database: Name of the database
        user: Database user
        password: Password for the user
        port: Database port
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Create connection string
        connection_string = f"host={host} dbname={database} user={user} password={password} port={port}"
        
        # Establish connection
        connection = psycopg2.connect(connection_string)
        
        print("Successfully connected to PostgreSQL database")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def execute_query(connection: psycopg2.extensions.connection, query: str):
    """
    Execute a query on the given connection.
    
    Args:
        connection: Active PostgreSQL connection
        query: SQL query to execute
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # If it's a SELECT query, fetch results
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            for row in results:
                print(row)
            return results
        else:
            # For INSERT, UPDATE, DELETE operations
            connection.commit()
            print("Query executed successfully")
            
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()

def main():
    """Main function to demonstrate PostgreSQL connection."""
    # You can set these as environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "password")
    db_port = os.getenv("DB_PORT", "5432")
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if conn:
        # Example query - you can replace this with your actual query
        execute_query(conn, "SELECT version();")
        
        # Close the connection
        conn.close()
        print("PostgreSQL connection closed")

if __name__ == "__main__":
    main()