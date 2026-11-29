
#!/bin/bash

# Author: Gaurav Sharma
# Script: sysinfo.sh
# Description: Displays system information

echo "================================"
echo "     SYSTEM INFORMATION REPORT"
echo "================================"

echo "Name: Gaurav Sharma"
echo "Roll Number: 2601010141"
echo "Date: $(date)"

echo
echo "CPU Information"

echo "CPU Model:"
grep -m 1 "model name" /proc/cpuinfo

echo "Number of Cores:"
nproc

echo
echo "Memory Information"

free -h

echo
echo "Top 3 Processes by CPU Usage"

ps aux --sort=-%cpu | head -n 4

echo
echo "Report generated successfully."
