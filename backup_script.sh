#!/bin/bash

# Function to create a backup of a file with a random name
create_backup() {
    local source_file="$1"
    
    # Check if source file is provided
    if [ -z "$source_file" ]; then
        echo "Usage: $0 <source_file>"
        echo "Please provide a file to backup."
        exit 1
    fi
    
    # Check if source file exists
    if [ ! -f "$source_file" ]; then
        echo "Error: File '$source_file' does not exist."
        exit 1
    fi
    
    # Generate a random filename for the backup
    # Using date +%s%N for nanosecond precision and adding random characters
    random_suffix=$(date +%s%N | md5sum | cut -d' ' -f1 | cut -c1-8)
    backup_filename="backup_$(basename "$source_file")_$random_suffix"
    
    # Create the backup
    cp "$source_file" "$backup_filename"
    
    if [ $? -eq 0 ]; then
        echo "Backup created successfully: $backup_filename"
    else
        echo "Error: Failed to create backup."
        exit 1
    fi
}

# Call the function with the provided argument
create_backup "$1"