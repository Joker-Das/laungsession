#!/bin/bash
echo "⚡ ONE-CLICK START"

# 1. Setup Tailscale
. ./scripts/setup_tailscale.sh

# 2. Check IP
echo " "
echo "=========================================="
echo "🌍 CONNECTION INFO"
echo "Your Tailscale IP is: $(tailscale ip)"
echo "Install Tailscale on your local PC to connect!"
echo "=========================================="
echo " "

# 3. Setup Backblaze Backup
. ./scripts/setup_rclone.sh

# 4. Check if data exists, if not, restore from Backblaze
if [ ! -d "data" ]; then
    . ./scripts/restore_data.sh
fi

# 5. Start Windows
. ./scripts/start_windows.sh

# 6. Start Backup Loop in Background
nohup bash ./scripts/start_backup_loop.sh > /tmp/backup.log 2>&1 &
echo "Background Backup Task ID: $!"

echo "⏱️ Idle Keep-Alive: Keep this terminal active for best results!"
