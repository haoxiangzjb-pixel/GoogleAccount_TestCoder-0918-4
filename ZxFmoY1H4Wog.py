import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name"""
    return 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def create_sqlite_table():
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Create a table with some example columns
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            age INTEGER,
            email TEXT UNIQUE,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    print(f"Table '{table_name}' created successfully!")
    
    # Insert some sample data
    sample_data = [
        ('Alice', 30, 'alice@example.com'),
        ('Bob', 25, 'bob@example.com'),
        ('Charlie', 35, 'charlie@example.com')
    ]
    
    cursor.executemany(f'INSERT INTO {table_name} (name, age, email) VALUES (?, ?, ?)', sample_data)
    
    # Commit the changes and close the connection
    conn.commit()
    conn.close()
    
    print("Sample data inserted successfully!")
    print(f"Database file: example.db")
    return table_name

if __name__ == "__main__":
    table_name = create_sqlite_table()
    print(f"Completed creation of table: {table_name}")