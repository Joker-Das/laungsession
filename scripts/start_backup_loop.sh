#!/bin/bash
FOLDER="${GITHUB_WORKSPACE:-$(pwd)}"
BACKUP_DEST="backblaze:codespace-windows-backup"

echo "📦 Backup Loop Started..."
echo "📍 Destination: Backblaze Bucket: codespace-windows-backup"

while true; do
    echo "🕒 Running Backup at $(date)..."
    
    # Sync Data folder to Backblaze
    rclone sync $FOLDER/data $BACKUP_DEST/data --progress
    
    # Sync Scripts (Optional)
    rclone sync $FOLDER/scripts $BACKUP_DEST/scripts --progress

    echo "⏳ Backup complete. Waiting 5 hours..."
    sleep 18000
done
