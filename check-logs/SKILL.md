---
name: check-logs
description: Reads authentication logs to detect suspicious access attempts, failed logins, or intrusion attempts. Activated when user sends /check_logs or asks about suspicious activity or authentication logs.
---

# Authentication Logs Skill

## Purpose
Analyze system authentication logs to detect suspicious activity, brute force attempts, or unauthorized access.

## ReAct Process
1. THINK: The user wants to detect suspicious access attempts in the system
2. ACT: Read the authentication logs
3. OBSERVE: Analyze patterns of failed logins, unknown users, or unusual IPs
4. THINK: Identify which entries represent security threats
5. ACT: Report suspicious activity and recommend blocking measures

## Execution
Run this script:
```bash
scripts/auth_logs.sh
```

## Output Format
- Total failed login attempts
- List of suspicious IPs
- Usernames targeted in attacks
- Recommendation to block suspicious IPs
