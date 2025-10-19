#!/bin/bash

# Script to create a backup of a file with a random name
# Usage: ./backup_script.sh <file_to_backup>

if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

file_to_backup="$1"

if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Generate a random name for the backup file using openssl
random_name=$(openssl rand -hex 8)
backup_file="${random_name}_$(basename "$file_to_backup")"

# Create the backup
cp "$file_to_backup" "$backup_file"

echo "Backup created: $backup_file"