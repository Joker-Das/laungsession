#!/bin/bash
echo "📥 Restoring data from Backblaze..."

mkdir -p data

# Restore only if backup exists
if rclone lsd backblaze:codespace-windows-backup/data 2>/dev/null; then
    rclone sync backblaze:codespace-windows-backup/data /workspaces/data --progress
    rclone sync backblaze:codespace-windows-backup/scripts /workspaces/scripts --progress
    echo "✅ Data Restored from Backblaze."
else
    echo "⚠️ No backup found on Backblaze yet."
fi
