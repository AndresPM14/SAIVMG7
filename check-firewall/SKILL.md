---
name: check-firewall
description: Checks current firewall rules using ufw and iptables. Activated when user sends /check_firewall or asks about firewall status or rules.
---

# Firewall Check Skill

## Purpose
Audit current firewall configuration to identify weak or missing rules.

## ReAct Process
1. THINK: The user wants to know the current firewall status and rules
2. ACT: Run firewall check script
3. OBSERVE: Analyze ufw and iptables rules
4. THINK: Identify missing or weak firewall rules
5. ACT: Report findings and suggest improvements

## Execution
Run this script:
```bash
scripts/firewall_check.sh
```

## Output Format
- Current UFW status (active/inactive)
- List of all firewall rules
- Ports that are open and should be reviewed
- Recommended rules to add
