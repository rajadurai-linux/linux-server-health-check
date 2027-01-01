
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
echo "----- DISK ALERT -----"

root_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

if [ "$root_usage" -ge 80 ]; then
    echo "WARNING: Root disk usage is ${root_usage}%"
else
    echo "OK: Root disk usage is ${root_usage}%"
fi
echo
echo "----- TOP 5 PROCESSES -----"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo
echo "===== HEALTH CHECK COMPLETED ====="
