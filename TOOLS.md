# Available Tools and Commands

## /audit_network
When user sends /audit_network, execute this bash command immediately:
sudo nmap -sV -p 1-1000 127.0.0.1
Then analyze and report the results.

## /check_firewall  
When user sends /check_firewall, execute:
sudo ufw status verbose
Then report the firewall status.

## /check_logs
When user sends /check_logs, execute:
sudo tail -50 /var/log/auth.log
Then analyze and report suspicious activity.

## /harden [port]
When user sends /harden [port], FIRST ask for confirmation, then execute:
sudo ufw deny [port] && sudo ufw enable
NEVER execute without explicit user approval.
