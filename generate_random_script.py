import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Content for the SQLite script
    sqlite_script = '''import sqlite3
import random
import string

def create_connection(db_file):
    """Create a database connection to the SQLite database specified by db_file"""
    conn = None
    try:
        conn = sqlite3.connect(db_file)
        print(f'Successfully connected to SQLite database: {db_file}')
    except sqlite3.Error as e:
        print(f'Error connecting to database: {e}')
    return conn

def create_table(conn):
    """Create a sample table in the SQLite database"""
    try:
        cursor = conn.cursor()
        
        # Create a sample table (you can modify this as needed)
        create_table_sql = """
        CREATE TABLE IF NOT EXISTS sample_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        """
        
        cursor.execute(create_table_sql)
        conn.commit()
        print('Table "sample_table" created successfully')
        
        # Insert some sample data
        sample_data = [
            ('John Doe', 'john@example.com', 30),
            ('Jane Smith', 'jane@example.com', 25),
            ('Bob Johnson', 'bob@example.com', 35)
        ]
        
        insert_sql = 'INSERT INTO sample_table (name, email, age) VALUES (?, ?, ?);'
        cursor.executemany(insert_sql, sample_data)
        conn.commit()
        print('Sample data inserted successfully')
        
    except sqlite3.Error as e:
        print(f'Error creating table: {e}')

def main():
    # Generate a random database name
    db_name = 'sample_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Create a database connection
    conn = create_connection(db_name)
    
    if conn is not None:
        # Create the table
        create_table(conn)
        
        # Close the connection
        conn.close()
        print(f'Connection to {db_name} closed')
    else:
        print('Error: Cannot create database connection')

if __name__ == '__main__':
    main()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(sqlite_script)
    
    print(f"SQLite script created successfully: {random_filename}")

if __name__ == '__main__':
    main()