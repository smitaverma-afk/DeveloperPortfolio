#!/bin/bash
# Author: Smita (2601010299)

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Directory '$1' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_FILE"

tar -czf "$BACKUP_PATH" -C "$(dirname "$1")" "$(basename "$1")"

if [ $? -eq 0 ]; then
    FILE_SIZE=$(du -sh "$BACKUP_PATH" | cut -f1)
    echo "Success: Created $BACKUP_FILE (Size: $FILE_SIZE)"
    echo "$TIMESTAMP | SUCCESS | $BACKUP_FILE ($FILE_SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$TIMESTAMP | FAILED | $1" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
