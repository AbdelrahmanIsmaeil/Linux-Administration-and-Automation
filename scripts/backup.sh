#!/bin/bash

SOURCE="backup_test"
BACKUP_DIR="backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_PATH="$BACKUP_DIR/backup_$DATE"

echo "Starting Backup..."

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory does not exist!"
    exit 1
fi

mkdir -p "$BACKUP_DIR"

if cp -r "$SOURCE" "$BACKUP_PATH"; then
    echo "Backup completed successfully!"
    echo "Backup saved at: $BACKUP_PATH"
else
    echo "Backup failed!"
    exit 1
fi
