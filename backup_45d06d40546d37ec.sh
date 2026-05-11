#!/bin/bash

# Backup script - backs up a directory to a timestamped folder

# Check if source directory is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <source_directory> [destination_directory]"
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FOLDER="backup_${TIMESTAMP}"

# Perform the backup
echo "Backing up '$SOURCE_DIR' to '$DEST_DIR/$BACKUP_FOLDER'..."
cp -r "$SOURCE_DIR" "$DEST_DIR/$BACKUP_FOLDER"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup location: $DEST_DIR/$BACKUP_FOLDER"
else
    echo "Error: Backup failed."
    exit 1
fi
