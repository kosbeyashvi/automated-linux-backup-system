#!/bin/bash

PROJECT_DIR="/home/yashvi/cloud-linux-backup"
BACKUP_DIR="$PROJECT_DIR/backups"
LOG="$PROJECT_DIR/logs/backup.log"

echo "===== BACKUP SYSTEM STATUS ====="

echo ""
echo "Total backups:"
find "$BACKUP_DIR" -maxdepth 1 -type f -name "company-backup-*.tar.gz" | wc -l

echo ""
echo "Latest backup:"
ls -t "$BACKUP_DIR"/company-backup-*.tar.gz 2>/dev/null | head -n 1

echo ""
echo "Storage used:"
du -sh "$BACKUP_DIR"

echo ""
echo "Recent backup activity:"
tail -n 5 "$LOG"
