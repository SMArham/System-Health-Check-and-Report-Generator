#!/bin/bash

REPORT="/tmp/system_health_report.txt"
DATE=$(date)

echo "SYSTEM HEALTH REPORT" > $REPORT
echo "Generated on: $DATE" >> $REPORT
echo "----------------------------------" >> $REPORT

echo "" >> $REPORT
echo "CPU USAGE:" >> $REPORT
top -bn1 | grep "Cpu(s)" >> $REPORT

echo "" >> $REPORT
echo "MEMORY USAGE:" >> $REPORT
free -h >> $REPORT

echo "" >> $REPORT
echo "DISK USAGE:" >> $REPORT
df -h >> $REPORT

echo "" >> $REPORT
echo "SYSTEM LOAD:" >> $REPORT
uptime >> $REPORT

echo "" >> $REPORT
echo "TOP 5 RUNNING PROCESSES (by CPU):" >> $REPORT
ps -eo pid,ppid,cmd,%cpu,%mem --sort=-%cpu | head -n 6 >> $REPORT

echo "" >> $REPORT
echo "REPORT COMPLETED SUCCESSFULLY" >> $REPORT
