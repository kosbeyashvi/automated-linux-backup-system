#!/bin/bash

set -euo pipefail

PROJECT_DIR="/home/yashvi/cloud-linux-backup"
BACKUP_DIR="$PROJECT_DIR/backups"
LOG="$PROJECT_DIR/logs/backup.log"

echo "===== BACKUP MONITORING REPORT ====="
echo ""

TOTAL=$(find "$BACKUP_DIR" -type f -name "company-backup-*.tar.gz" | wc -l)

echo "Total backups: $TOTAL"

LATEST=$(ls -t "$BACKUP_DIR"/company-backup-*.tar.gz 2>/dev/null | head -n 1 || true)

if [ -n "$LATEST" ]; then
    echo "Latest backup: $(basename "$LATEST")"
    echo "Backup size: $(du -h "$LATEST" | cut -f1)"
else
    echo "No backups found."
fi

echo ""
echo "Recent backup activity:"
tail -n 5 "$LOG"
