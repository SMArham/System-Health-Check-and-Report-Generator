# System Health Check and Report Generator

## Overview
This project is a Linux-based system health check and report generator.  
It monitors the system, generates a detailed report, and sends it via email automatically.  

The script collects important information like CPU usage, memory usage, disk space, system load, and top running processes.  
It also ensures internet connectivity and installs necessary packages for email functionality.  

---

## Features
- Check internet connection before running  
- Install required packages: `postfix` and `mailutils`  
- Configure Gmail App Password for secure email sending  
- Monitor CPU, memory, disk usage, and system load  
- List top running processes  
- Generate a human-readable report in text format  
- Send the report automatically to an email  
