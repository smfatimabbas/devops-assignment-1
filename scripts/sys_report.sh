#!/bin/bash
# sys_report.sh - prints a short report about this machine.

# Command substitution: run a command and store its output in a variable
HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "===== System Report ====="
echo "Hostname     : $HOST"
echo "Date         : $TODAY"
echo "Current user : $(whoami)"
echo
echo "Disk usage of / :"
df -h /
