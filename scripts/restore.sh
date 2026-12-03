#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="/home/yashvi/cloud-linux-backup"
BACKUP_DIR="$PROJECT_DIR/backups"
RESTORE_DIR="$PROJECT_DIR/restored"
LOG="$PROJECT_DIR/logs/restore.log"

mkdir -p "$RESTORE_DIR" "$PROJECT_DIR/logs"

echo "Available backups:"
ls -1 "$BACKUP_DIR"/*.tar.gz

echo ""
read -p "Enter backup filename: " BACKUP_NAME

BACKUP_FILE="$BACKUP_DIR/$BACKUP_NAME"

if [ ! -f "$BACKUP_FILE" ]; then
    echo "$(date): ERROR - Backup not found" >> "$LOG"
    echo "Backup file not found!"
    exit 1
fi

mkdir -p "$RESTORE_DIR"

tar -xzf "$BACKUP_FILE" -C "$RESTORE_DIR"

echo "$(date): Restore successful - $BACKUP_NAME" >> "$LOG"

echo "Backup restored successfully!"#!/bin/bash

PROJECT_DIR="/home/yashvi/cloud-linux-backup"
BACKUP_DIR="$PROJECT_DIR/backups"
RESTORE_DIR="$PROJECT_DIR/restored"
LOG="$PROJECT_DIR/logs/restore.log"

echo "Available backups:"
ls -lh "$BACKUP_DIR"/*.tar.gz

echo ""
read -p "Enter backup filename: " BACKUP_NAME

BACKUP_FILE="$BACKUP_DIR/$BACKUP_NAME"

if [ ! -f "$BACKUP_FILE" ]; then
    echo "Error: Backup file not found!"
    exit 1
fi

mkdir -p "$RESTORE_DIR"

tar -xzf "$BACKUP_FILE" -C "$RESTORE_DIR"

echo "$(date): Successfully restored $BACKUP_NAME" >> "$LOG"

echo "Files restored successfully!"
