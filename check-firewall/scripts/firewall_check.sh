#!/bin/bash
echo "=== SecOps AI - Firewall Check ==="
echo "--- UFW Status ---"
sudo ufw status verbose
echo ""
echo "--- IPTables Rules ---"
sudo iptables -L -n -v
echo "=================================="
echo "Firewall check complete."
