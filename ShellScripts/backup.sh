
#!/bin/bash

# Author: Gaurav Sharma
# Script: backup.sh
# Description: Creates a compressed backup of a folder

if [ $# -ne 1 ]; then
    echo "Usage: $0 <folder_to_backup>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
FOLDER_NAME=$(basename "$SOURCE")
BACKUP_FILE="$BACKUP_DIR/backup_${FOLDER_NAME}_${DATE}.tar.gz"

tar -czf "$BACKUP_FILE" "$SOURCE"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "Backup successful!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"
else
    echo "Error: Backup failed."
    exit 1
fi

echo "Backup completed on: $(date)"
