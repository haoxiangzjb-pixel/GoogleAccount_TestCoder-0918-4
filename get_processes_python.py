#!/usr/bin/env python3
"""
Python script to get a list of processes and save to a file with a random name
This serves as an equivalent to the PowerShell script in a Linux environment
"""

import psutil
import random
import string

def generate_random_filename():
    """Generate a random filename with a .txt extension"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"processes_{random_part}.txt"

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the list of processes
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username', 'status']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Handle cases where process disappears or access is denied
            pass
    
    # Write the process list to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("Process List:\n")
        f.write("=" * 50 + "\n")
        for proc in processes:
            f.write(f"PID: {proc['pid']}, Name: {proc['name']}, User: {proc['username']}, Status: {proc['status']}\n")
    
    print(f"Process list saved to {random_filename}")

if __name__ == "__main__":
    main()