#!/bin/bash
TEST_HOST="127.0.0.1"
TIMEOUT=3
LOG_FILE="/root/healt.log"

timeout $TIMEOUT bash -c "</dev/tcp/$TEST_HOST/443" >/dev/null 2>&1
STATUS_443=$?

timeout $TIMEOUT bash -c "</dev/tcp/$TEST_HOST/80" >/dev/null 2>&1
STATUS_80=$?

if [ $STATUS_443 -ne 0 ] || [ $STATUS_80 -ne 0 ]; then
    logger -t AUTO_HEAL "RTO (Status 443: $STATUS_443, Status 80: $STATUS_80). Memulai restart HAProxy & Nginx..."
    NOW=$(date "+%Y-%m-%d %H:%M:%S")
    LOG_MSG="[$NOW] RTO (Status 443: $STATUS_443, Status 80: $STATUS_80). Memulai restart HAProxy & Nginx..."
    echo "$LOG_MSG" >> "$LOG_FILE"
    systemctl restart haproxy nginx
    sleep 3
fi
