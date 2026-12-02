
#!/bin/bash

# Student Name: Sanskriti Verma
# Purpose: Create a folder backup

echo "================================"
echo "       BACKUP AUTOMATION"
echo "================================"

# Check whether folder name is provided
if [ -z "$1" ]; then
    echo "Please provide a folder name."
    echo "Usage: ./backup.sh foldername"
    exit 1
fi

# Check whether folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist!"
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate date and time
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup filename
FILENAME="backup_${TIMESTAMP}.tar.gz"

# Compress the folder
tar -czf "$BACKUP_DIR/$FILENAME" "$1"

# Check backup status
if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Backup File: $FILENAME"
    echo "Backup Location: $BACKUP_DIR"
    echo "Backup Size:"
    du -h "$BACKUP_DIR/$FILENAME"
else
    echo "Backup failed!"
    exit 1
fi
