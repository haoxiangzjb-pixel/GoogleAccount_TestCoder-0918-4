import psycopg2
from psycopg2 import sql
import os
from typing import Optional

class PostgreSQLConnector:
    """
    A class to handle PostgreSQL connections using psycopg2
    """
    
    def __init__(self, host: str = "localhost", database: str = "postgres", 
                 user: str = "postgres", password: str = "", port: int = 5432):
        """
        Initialize the PostgreSQL connection parameters
        
        Args:
            host: Database host address
            database: Name of the database
            user: Username for authentication
            password: Password for authentication
            port: Port number for the database
        """
        self.host = host
        self.database = database
        self.user = user
        self.password = password
        self.port = port
        self.connection = None
    
    def connect(self) -> bool:
        """
        Establish connection to PostgreSQL database
        
        Returns:
            bool: True if connection successful, False otherwise
        """
        try:
            self.connection = psycopg2.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password,
                port=self.port
            )
            print("Successfully connected to PostgreSQL database")
            return True
        except psycopg2.Error as e:
            print(f"Error connecting to PostgreSQL: {e}")
            return False
    
    def execute_query(self, query: str, params: Optional[tuple] = None):
        """
        Execute a SELECT query
        
        Args:
            query: SQL query string
            params: Parameters for the query (optional)
            
        Returns:
            Query results
        """
        if not self.connection:
            print("No active database connection")
            return None
            
        try:
            cursor = self.connection.cursor()
            cursor.execute(query, params)
            results = cursor.fetchall()
            cursor.close()
            return results
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            return None
    
    def execute_command(self, command: str, params: Optional[tuple] = None) -> bool:
        """
        Execute a non-SELECT command (INSERT, UPDATE, DELETE)
        
        Args:
            command: SQL command string
            params: Parameters for the command (optional)
            
        Returns:
            bool: True if command executed successfully, False otherwise
        """
        if not self.connection:
            print("No active database connection")
            return False
            
        try:
            cursor = self.connection.cursor()
            cursor.execute(command, params)
            self.connection.commit()
            cursor.close()
            return True
        except psycopg2.Error as e:
            print(f"Error executing command: {e}")
            self.connection.rollback()
            return False
    
    def close_connection(self):
        """
        Close the database connection
        """
        if self.connection:
            self.connection.close()
            print("Database connection closed")


def main():
    """
    Example usage of the PostgreSQL connector
    """
    # You can set environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "")
    db_port = int(os.getenv("DB_PORT", 5432))
    
    # Create connector instance
    db = PostgreSQLConnector(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    # Connect to database
    if db.connect():
        # Example query (commented out to prevent errors if table doesn't exist)
        # results = db.execute_query("SELECT version();")
        # if results:
        #     print("PostgreSQL version:", results[0][0])
        
        # Close the connection
        db.close_connection()
    else:
        print("Failed to connect to database")


if __name__ == "__main__":
    main()