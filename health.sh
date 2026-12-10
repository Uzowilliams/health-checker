#!/bin/bash
echo "=== Health Report ==="
date
echo "--- Disk space ---"
df -h /
echo "--- Memory ---"
free -h
echo "--- Running since ---"
uptime
echo "--- Disk check ---"
LIMIT=80
USAGE=$(df / --output=pcent | tail -1 | tr -dc '0-9')

if [ "$USAGE" -ge "$LIMIT" ]; then
 echo "WARNING: disk is ${USAGE}% full"
else
 echo "OK: disk is ${USAGE}% full"
fi
