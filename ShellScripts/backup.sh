#!/usr/bin/env bash
# Author: Pradeep Chaudhary

if [ "$#" -lt 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="$1"
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Directory '$SOURCE_DIR' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"
LOG_FILE="$BACKUP_DIR/backup.log"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"
STATUS=$?

if [ "$STATUS" -eq 0 ]; then
  ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Success: Created $ARCHIVE_NAME (Size: $ARCHIVE_SIZE)"
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: $ARCHIVE_NAME ($ARCHIVE_SIZE) from $SOURCE_DIR" >> "$LOG_FILE"
else
  echo "Error: Backup failed for '$SOURCE_DIR'."
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: Failed backup for $SOURCE_DIR" >> "$LOG_FILE"
  exit 1
fi
