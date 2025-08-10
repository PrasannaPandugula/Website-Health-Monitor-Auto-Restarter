# Website Health Monitor & Auto-Restarter

A Bash script that monitors a website's health and automatically restarts its Docker container if it goes down.  
Perfect for DevOps portfolio demonstration.

## Features
- Checks website HTTP status code using `curl`
- Logs all activities to a file
- Restarts Docker container on a remote server via SSH
- Uses environment variables for easy configuration
- Works with `cron` for automated scheduling

## How It Works
1. Script checks if website returns `200 OK`
2. If down → SSH to server → Pull latest Docker image → Restart container
3. Logs everything in `logs/monitor.log`
4. Can be run manually or via cron job

## Email Notifications
This script can send email alerts alongside Slack/Teams.

## Requirements
- Bash
- curl
- SSH access to remote server
- Docker installed on remote server

## Run the Script
./monitor.sh

## Schedule with cron
crontab -e
*/5 * * * * /path/to/monitor.sh
