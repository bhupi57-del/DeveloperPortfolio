#!/usr/bin/env bash
# Author: Bhupender Saini (Roll No: 2601730157)
# Description: Compressed folder backup script with validation and logging

if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder '$SOURCE_DIR' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

tar --exclude='.git' -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
    echo "Backup created successfully!"
    echo "Filename : $ARCHIVE_NAME"
    echo "Location : $ARCHIVE_PATH"
    echo "Size     : $SIZE"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Created $ARCHIVE_NAME ($SIZE) from $SOURCE_DIR" >> "$LOG_FILE"
else
    echo "Error: Backup failed."
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: Could not back up $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi
