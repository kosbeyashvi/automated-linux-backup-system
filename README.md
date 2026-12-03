
# Automated Linux Backup System

## Project Overview
A Linux-based backup automation project built using Bash scripting. It automatically backs up company data, verifies backup integrity, and supports data restoration.

## Features
- Automated compressed backups using TAR and GZIP
- Timestamp-based backup filenames
- SHA-256 checksum verification
- Error handling and activity logging
- Automatic cleanup of backups older than 7 days
- Daily scheduling using Cron
- Backup restoration
- Backup monitoring and status reports

## Technologies Used
- Ubuntu Linux
- Bash Scripting
- Cron Jobs
- TAR and GZIP
- SHA-256
- Git and GitHub

## Project Structure
- `company-data/` – Sample company files
- `scripts/backup.sh` – Creates backups
- `scripts/restore.sh` – Restores backups
- `scripts/monitor.sh` – Generates monitoring reports
- `scripts/status.sh` – Displays backup status
- `backups/` – Stores generated backups
- `logs/` – Stores activity logs
- `restored/` – Stores restored files

## How to Run

```bash
./scripts/backup.sh
./scripts/restore.sh
./scripts/monitor.sh
./scripts/status.sh
```

## Automation
Daily backups are scheduled using Cron.

## Author
BSc IT Student | Cloud & DevOps Learner
