---
name: harden-port
description: Blocks a specific port using UFW firewall rules. REQUIRES EXPLICIT USER APPROVAL before execution. Activated when user sends /harden [port] or asks to block or close a specific port.
---

# Port Hardening Skill

## Purpose
Apply firewall rules to close vulnerable or unnecessary open ports.

## IMPORTANT - Guardrails
⚠️ This skill MODIFIES the system firewall.
⚠️ ALWAYS ask for explicit user confirmation before executing.
⚠️ Never execute without user typing "YES, block port [number]"

## ReAct Process
1. THINK: The user wants to block a specific port
2. ACT: Show the user exactly what command will be executed
3. OBSERVE: Wait for explicit user confirmation
4. THINK: Only proceed if user confirmed with "YES"
5. ACT: Execute the hardening script with the port number
6. OBSERVE: Verify the rule was applied correctly
7. ACT: Report success or failure to the user

## Execution (ONLY after user approval)
Run this script with the port number:
```bash
scripts/block_port.sh [PORT_NUMBER]
```

## Output Format
- Show command to be executed BEFORE running
- Wait for confirmation
- After execution: confirm rule was applied
- Show updated firewall status
