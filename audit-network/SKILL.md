---
name: audit-network
description: Runs a silent nmap scan on the local VM to detect open ports and vulnerable services. Activated when user sends /audit_network or asks to scan ports or audit the network.
---

# Network Audit Skill

## Purpose
Perform a security audit of the local VM by scanning open ports and identifying vulnerable services.

## ReAct Process
1. THINK: The user wants to know which ports are exposed and if any services are vulnerable
2. ACT: Run the nmap scan script
3. OBSERVE: Analyze the scan results
4. THINK: Identify which ports represent security risks
5. ACT: Report findings and recommend hardening actions

## Execution
Run this script:
```bash
scripts/nmap_scan.sh
```

## Output Format
After scanning, always respond with:
- List of open ports found
- Services detected on each port
- Risk level (HIGH/MEDIUM/LOW) for each service
- Recommended action for vulnerable ports
- Ask user: "Would you like me to close any of these ports?"
