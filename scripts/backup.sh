#!/bin/bash

set -Eeuo pipefail
trap 'echo "$(date): ERROR - Script failed at line $LINENO" >> "$LOG"' ERR
PROJECT_DIR="/home/yashvi/cloud-linux-backup"
cd "$PROJECT_DIR"

SOURCE="$PROJECT_DIR/company-data"
DEST="$PROJECT_DIR/backups"
LOG="$PROJECT_DIR/logs/backup.log"

DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$DEST/company-backup-$DATE.tar.gz"
TEMP_FILE="$BACKUP_FILE.tmp"

mkdir -p "$DEST" "$PROJECT_DIR/logs"

# Check source directory
if [ ! -d "$SOURCE" ]; then
    echo "$(date): ERROR - Source folder missing" >> "$LOG"
    echo "Backup failed: Source folder not found!"
    exit 1
fi

# Create backup
if tar -czf "$TEMP_FILE" -C "$PROJECT_DIR" "company-data"; then

    mv "$TEMP_FILE" "$BACKUP_FILE"

    echo "$(date): Backup successful - $BACKUP_FILE" >> "$LOG"

    # Generate checksum
    sha256sum "$BACKUP_FILE" >> "$LOG"

    # Remove backups older than 7 days
    find "$DEST" -type f -name "company-backup-*.tar.gz" -mtime +7 -delete

    echo "Backup completed successfully!"

else
    rm -f "$TEMP_FILE"
    echo "$(date): ERROR - Backup creation failed" >> "$LOG"
    echo "Backup failed!"
    exit 1
fi
