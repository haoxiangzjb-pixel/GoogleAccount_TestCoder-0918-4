import mysql.connector
from mysql.connector import Error

def execute_select_query():
    """
    Function to connect to MySQL and execute a SELECT query
    """
    connection = None
    try:
        # Database connection parameters
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL server host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table and query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print("Total number of rows in table: ", cursor.rowcount)
            print("\nPrinting each row's column values:")
            
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Closing database connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

# Execute the function
if __name__ == "__main__":
    execute_select_query()