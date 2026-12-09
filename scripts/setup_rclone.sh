#!/bin/bash
echo "🔄 Setting up Backblaze Backup..."

DIR=/root/.config/rclone
mkdir -p $DIR

# Create rclone.conf
cat > $DIR/rclone.conf <<EOF
[backblaze]
type = s3
provider = Other
access_key_id = 003e7e9c8e37c1d0000000001       # <<< REPLACE WITH YOUR KEY ID
secret_access_key = K003Dz0AmZ3Dt6EwHttReJEkr6LL2sI      # <<< REPLACE WITH YOUR FULL KEY
endpoint = s3.eu-central-003.backblazeb2.com
location = eu-central-003
acl = private
EOF

echo "✅ Backblaze configured."
