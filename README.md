# Linux SRE Monitoring Lab

## Overview
This project is a simple Linux-based monitoring system built using Bash.

It tracks system performance and service health while simulating real-world failure scenarios.

## Features
- CPU, Memory, and Disk monitoring
- Nginx service health checks
- Failure detection and alerting
- Automated execution using cron
- Log-based monitoring

## How It Works
The script collects system metrics and writes them to a log file:

/var/log/system_monitor.log
# Linux SRE Monitoring Lab

## Overview
This project is a Linux-based monitoring system built using Bash.

## Features
- CPU, Memory, Disk monitoring
- Nginx service health check
- Failure detection
- Alert system
- Cron automation

## How it works
The script checks system metrics and logs them to:

/var/log/system_monitor.log

It also checks nginx:
- active → normal
- inactive → alert

## Automation
Runs every 10 minutes using cron

## Example
CPU Usage: 34%
Memory Usage: 45%
Disk Usage: 9%
Uptime: up 44 minutes
Nginx Status: inactive
⚠️ ALERT: Nginx is DOWN

## Author
Olashile Agaba
