import os
import random
import string
import shutil

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_mysql_script():
    """Create a MySQL SELECT query script with a random filename"""
    # MySQL script content
    mysql_script_content = '''import mysql.connector
import random
import string

def execute_select_query():
    """
    Connects to a MySQL database and executes a SELECT query.
    Replace the connection parameters with your actual database credentials.
    """
    try:
        # Database connection parameters - replace with your actual credentials
        connection = mysql.connector.connect(
            host='localhost',  # Replace with your host
            database='your_database',  # Replace with your database name
            user='your_username',  # Replace with your username
            password='your_password'  # Replace with your password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - modify as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table and query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
    
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_select_query()
'''

    # Generate random filename
    random_filename = generate_random_filename()
    random_file_path = os.path.join('/workspace', random_filename)
    
    # Write the MySQL script to the randomly named file
    with open(random_file_path, 'w') as file:
        file.write(mysql_script_content)
    
    print(f"MySQL SELECT query script has been saved to: {random_file_path}")
    return random_file_path

if __name__ == "__main__":
    create_mysql_script()