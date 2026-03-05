#!/opt/homebrew/bin/bash
# UPDATE THIS PATH to your WireGuard .conf file
CONF_PATH="/Users/YOURUSERNAME/clawd/skills/telnyx-network/wg-yourname-mac.conf"

# Bring up WireGuard if not already up
if ! /sbin/ifconfig 2>/dev/null | grep -q "172\.27\."; then
    /opt/homebrew/bin/bash /opt/homebrew/bin/wg-quick up "$CONF_PATH"
fi

# Keep process alive so WireGuard's background route monitor isn't killed
while true; do sleep 3600; done
