#!/bin/bash
# Website Health Monitor & Auto-Restarter
# Author: Prasanna (DevOps Portfolio Project)

# Load environment variables
source cofig.env

timestamp=$(date "+%y-%m-%d %H:%M:%S")

#create logs directory if it doesn't exist
mkdir -p logs

LOG_FILE="logs/monitor.log"

log(){
    echo "[$timestame] $1 | tee -a $LOG_FILE"
}

# Function to check website status
check_website() {
    status_code=$(curl -s -o /dev/null -w "%{http_code}" "$APP_URL")
}

#Function: Restart the app
restart_app() {
    log "Restarting docker container: $DOCKER_CONTAINER_NAME"
    ssh "$REMOTE_USER@$REMOTE_SERVER" "docker pull $DOCKER_IMAGE && docker restart $DOCKER_CONTAINER_NAME"
}

#Send mail notifaction 
send_email() {
    local subject="$1"
    local body="$2"
    echo "$body" | mail -s "$subject" -a "From: $EMAIL_FROM" "$EMAIL_TO"
}

#Function: main workflow
main() {
    log "check the application health at $APP_URL.."
    status=$(check_website)

    if [ "$status" -eq 200 ]; then
       log "Application is healthy"
       send_email "RESOLVED: $APP_URL Back Online" "The website is healthy after restart."
    else
       log "Application is down! status code: $status"
       restart_app
       log "Restart complete.. rechecking"
       sleep 5
       new_status=$(check_status)
       if ["$new_status" -eq 200]; then
           log "Application is back to online"
       else
           log "Restart failed. Manual intervention required."
           send_email "FAILED: $APP_URL Restart" "Restart attempt failed. Manual intervention required."
       fi
    fi
}

# Run the main function
main