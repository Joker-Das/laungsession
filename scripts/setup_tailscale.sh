#!/bin/bash
echo "🔧 Setting up Tailscale..."

# Install Tailscale
curl -fsSL https://tailscale.com/install.sh | sh

# Start the service
sudo systemctl enable tailscale && sudo systemctl start tailscale

# Login using the Auth Key
if [ ! -z "$TAILSCALE_AUTHKEY" ]; then
    sudo tailscale up --authkey=$TAILSCALE_AUTHKEY
    echo "✅ Authenticated via Secret Key."
else
    echo "⚠️ No Auth Key found. Open this URL to approve:"
    sudo tailscale up --authkey=authurl
fi

# Get the Tailscale IP
IP=$(tailscale ip)
echo "🌐 Tailscale IP: $IP"
echo "🔗 Store this IP to connect VNC apps!"
