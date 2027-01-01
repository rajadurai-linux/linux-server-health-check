
#!/bin/bash

echo "================================"
echo "       LINUX SERVER HEALTH"
echo "================================"

echo
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"

echo
echo "----- CPU LOAD -----"
uptime

echo
echo "----- MEMORY USAGE -----"
free -h

echo
echo "----- DISK USAGE -----"
df -h

echo
echo "----- TOP 5 PROCESSES -----"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo
echo "===== HEALTH CHECK COMPLETED ====="
