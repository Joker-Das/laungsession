#!/bin/bash
echo "📥 Restoring data from Backblaze..."

mkdir -p data

# Restore only if backup exists
if rclone lsd backblaze:ambrosiatique/data 2>/dev/null; then
    rclone sync backblaze:ambrosiatique/data /workspaces/data --progress
    rclone sync backblaze:ambrosiatique/scripts /workspaces/scripts --progress
    echo "✅ Data Restored from Backblaze."
else
    echo "⚠️ No backup found on Backblaze yet."
fi
