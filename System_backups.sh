#!/bin/bash

SOURCE_DIR="/home/shruti-behera/Downloads"
BACKUP_DIR="/home/shruti-behera/Desktop/wipro/project/backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Ensure backup directory exists
mkdir -p "$BACKUP_DIR"

# Create compressed backup
tar -czf "$BACKUP_FILE" "$SOURCE_DIR" 2>/dev/null

# Verify backup success
if [ $? -eq 0 ]; then
    echo "✅ Backup successful: $BACKUP_FILE"
else
    echo "❌ Backup failed!"
fi

