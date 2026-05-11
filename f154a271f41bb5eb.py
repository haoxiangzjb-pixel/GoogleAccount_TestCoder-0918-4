#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
"""

import psycopg2
from psycopg2 import Error


def connect_to_postgresql(host="localhost", database="your_database", user="your_user", password="your_password", port=5432):
    """
    Establish a connection to a PostgreSQL database.
    
    Args:
        host (str): Database server host
        database (str): Database name
        user (str): Database user
        password (str): User password
        port (int): Database port
    
    Returns:
        connection: PostgreSQL connection object or None if failed
    """
    connection = None
    try:
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        print("Successfully connected to PostgreSQL database!")
        return connection
    except Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def main():
    # Update these parameters with your actual PostgreSQL credentials
    connection = connect_to_postgresql(
        host="localhost",
        database="your_database",
        user="your_user",
        password="your_password",
        port=5432
    )
    
    if connection:
        try:
            cursor = connection.cursor()
            cursor.execute("SELECT version();")
            db_version = cursor.fetchone()
            print(f"PostgreSQL version: {db_version[0]}")
            cursor.close()
        except Error as e:
            print(f"Database query error: {e}")
        finally:
            if connection:
                connection.close()
                print("Database connection closed.")


if __name__ == "__main__":
    main()
