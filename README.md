# Linux Nginx Server Administration Project

## Project Overview
This project automates Nginx server management and performs server health monitoring using Bash scripts.

## Features
- Nginx service management
- Start/stop/restart Nginx
- Server health monitoring
- Disk usage monitoring
- Memory usage monitoring
- CPU usage monitoring
- Cron-based automated checks

## Files

### manage_nginx.sh
Used to manage Nginx service operations:
- Start
- Stop
- Restart
- Check status

### server_health_check.sh
Monitors:
- CPU usage
- Memory usage
- Disk usage
- Running services

## Technologies Used
- Kali Linux
- Bash scripting
- Nginx
- Cron
- Git/GitHub

## How to Run

Give permission:

chmod +x *.sh

Run:

./manage_nginx.sh

./server_health_check.sh
