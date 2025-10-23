import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgresql(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host (default: localhost)
        database: Database name (default: postgres)
        user: Database user (default: postgres)
        password: Database password
        port: Database port (default: 5432)
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Create connection string
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def execute_query(connection: psycopg2.extensions.connection, query: str):
    """
    Execute a query on the given connection
    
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
            # For INSERT, UPDATE, DELETE, etc., commit the transaction
            connection.commit()
            print("Query executed successfully")
            
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()

def main():
    """Main function demonstrating PostgreSQL connection"""
    
    # Get database credentials from environment variables if available
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "")
    db_port = int(os.getenv("DB_PORT", "5432"))
    
    # Connect to PostgreSQL
    conn = connect_to_postgresql(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if conn:
        # Example: Execute a simple query
        execute_query(conn, "SELECT version();")
        
        # Close the connection
        conn.close()
        print("Connection closed")

if __name__ == "__main__":
    main()