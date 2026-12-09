#!/bin/bash
echo "🚀 Starting Windows Container..."

# Check if container exists
docker stop codespace-win 2>/dev/null
docker rm codespace-win 2>/dev/null

# Pull Image
docker pull ghcr.io/linuxserver/windows:latest

# Run Container
docker run -d \
  --name codespace-win \
  --network host \
  -e PUID=1000 \
  -e PGID=1000 \
  -e TZ=UTC \
  -v ${GITHUB_WORKSPACE:-$(pwd)}/data:/data \
  ghcr.io/linuxserver/windows:latest

sleep 5

echo "✅ Windows is running!"
echo "🔗 Access via Tailscale IP : 5900 (Password: admin)"
echo "🔗 Access via VS Code Browser : Port 8080"
