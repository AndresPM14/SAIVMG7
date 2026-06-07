#!/bin/bash
PORT=$1
if [ -z "$PORT" ]; then
  echo "ERROR: No port specified."
  echo "Usage: block_port.sh [PORT_NUMBER]"
  exit 1
fi
echo "=== SecOps AI - Port Hardening ==="
echo "Blocking port: $PORT"
sudo ufw deny $PORT
sudo ufw enable
echo ""
echo "--- Updated firewall status ---"
sudo ufw status verbose
echo "=================================="
echo "Port $PORT has been blocked successfully."
