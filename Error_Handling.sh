#!/bin/bash
LOG_FILE="/home/$USER/maintenance.log"

log() {
    echo "$(date +"%Y-%m-%d %H:%M:%S") : $1" | tee -a "$LOG_FILE"
}

log "Starting backup..."
SOURCE_DIR="/home/shruti-behera/Documents"
BACKUP_DIR="/home/shruti-behera/backups"
mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/backup_$(date +"%Y%m%d_%H%M%S").tar.gz" "$SOURCE_DIR"

if [ $? -eq 0 ]; then
    log "Backup successful."
else
    log "Backup failed."
fi
