#!/bin/bash
echo "=== SecOps AI - Authentication Logs ==="
echo "--- Last 50 auth log entries ---"
sudo tail -50 /var/log/auth.log
echo ""
echo "--- Failed login attempts ---"
sudo grep "Failed password" /var/log/auth.log | tail -20
echo ""
echo "--- Suspicious IPs ---"
sudo grep "Failed password" /var/log/auth.log | awk '{print $11}' | sort | uniq -c | sort -rn | head -10
echo "======================================="
echo "Log analysis complete."
