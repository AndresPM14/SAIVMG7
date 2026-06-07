#!/bin/bash
echo "=== SecOps AI - Network Audit ==="
echo "Scanning local VM ports 1-1000..."
echo "=================================="
sudo nmap -sV -p 1-1000 127.0.0.1
echo "=================================="
echo "Scan complete."
