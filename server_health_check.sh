#!/bin/bash

LOGFILE="/var/log/health_check.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
PASS=0
FAIL=0

log() {
    echo "[$TIMESTAMP] $1" | tee -a "$LOGFILE"
}

check_service() {
    SERVICE=$1
    if systemctl is-active --quiet "$SERVICE"; then
        log "PASS: $SERVICE is running"
        ((PASS++))
    else
        log "FAIL: $SERVICE is NOT running"
        ((FAIL++))
    fi
}

check_port() {
    PORT=$1
    NAME=$2
    if ss -tln | grep -q ":$PORT "; then
        log "PASS: Port $PORT ($NAME) is open"
        ((PASS++))
    else
        log "FAIL: Port $PORT ($NAME) is NOT open"
        ((FAIL++))
    fi
}

check_disk() {
    USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
    if [ "$USAGE" -lt 80 ]; then
        log "PASS: Disk usage ${USAGE}%"
        ((PASS++))
    else
        log "FAIL: Disk usage ${USAGE}%"
        ((FAIL++))
    fi
}

check_memory() {
    FREE=$(free | awk 'NR==2{printf "%.0f",$4/$2*100}')
    if [ "$FREE" -gt 10 ]; then
        log "PASS: Free memory ${FREE}%"
        ((PASS++))
    else
        log "FAIL: Low memory (${FREE}%)"
        ((FAIL++))
    fi
}

check_http() {
    CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
    if [ "$CODE" = "200" ]; then
        log "PASS: HTTP response $CODE"
        ((PASS++))
    else
        log "FAIL: HTTP response $CODE"
        ((FAIL++))
    fi
}

log "========================================"
log "Server Health Check Started"
log "========================================"

check_service nginx
check_port 80 HTTP
check_port 22 SSH
check_disk
check_memory
check_http

log "========================================"
log "Health Check Complete: PASS=$PASS FAIL=$FAIL"
log "========================================"
