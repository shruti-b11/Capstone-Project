#!/bin/bash

LOG_FILE="/var/log/syslog"
KEYWORDS=("error" "fail" "warning")

echo "-------------- Monitoring log file: $LOG_FILE ---------------"

for WORD in "${KEYWORDS[@]}"; do
    COUNT=$(grep -i "$WORD" "$LOG_FILE" | wc -l)
    if [ "$COUNT" -gt 0 ]; then
        echo "Found $COUNT occurrences of '$WORD' in logs."
    fi
done
