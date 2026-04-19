#!/bin/bash

LOG_FILE="/var/log/system_monitor.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
MEMORY=$(free -m | awk 'NR==2{printf "%.2f%%", $3*100/$2 }')
DISK=$(df -h / | awk 'NR==2 {print $5}')
UPTIME=$(uptime -p)
NGINX_STATUS=$(systemctl is-active nginx)
if [ "$NGINX_STATUS" != "active" ]; then
    ALERT="⚠️ ALERT: Nginx is DOWN"
else
    ALERT="Nginx is running normally"
fi

echo "[$TIMESTAMP]" | sudo tee -a $LOG_FILE
echo "CPU Usage: $CPU%" | sudo tee -a $LOG_FILE
echo "Memory Usage: $MEMORY" | sudo tee -a $LOG_FILE
echo "Disk Usage: $DISK" | sudo tee -a $LOG_FILE
echo "Uptime: $UPTIME" | sudo tee -a $LOG_FILE
echo "Nginx Status: $NGINX_STATUS" | sudo tee -a $LOG_FILE
echo "$ALERT" | sudo tee -a $LOG_FILE
echo "-------------------------" | sudo tee -a $LOG_FILE
