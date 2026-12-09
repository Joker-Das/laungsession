#!/bin/bash
echo "🔄 Setting up Backblaze Backup..."

DIR=/root/.config/rclone
mkdir -p $DIR

# Create rclone.conf
cat > $DIR/rclone.conf <<EOF
[backblaze]
type = s3
provider = Other
access_key_id = YOUR_APPLICATION_KEY_ID_HERE       # <<< REPLACE WITH YOUR KEY ID
secret_access_key = YOUR_APPLICATION_KEY_HERE      # <<< REPLACE WITH YOUR FULL KEY
endpoint = s3.us-west-004.backblazeb2.com
location = us-west-004
acl = private
EOF

echo "✅ Backblaze configured."
