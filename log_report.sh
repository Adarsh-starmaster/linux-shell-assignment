#!/usr/bin/env bash
# log_report.sh - summarise a web server access log.
# Author: Adarsh Singh
# Usage: ./log_report.sh <logfile>

if [ $# -ne 1 ]; then
    echo "Usage: $0 <logfile>"
    echo "Example: $0 access.log"
    exit 1
fi

LOG="$1"

if [ ! -f "$LOG" ]; then
    echo "Error: file '$LOG' not found."
    exit 1
fi

total=$(wc -l < "$LOG")
# Field 9 is the HTTP status code in Apache/Nginx common/combined log format
errors_404=$(awk '$9 == 404' "$LOG" | wc -l)

echo "========== Log Report: $LOG =========="
echo "Total requests : $total"
echo "404 errors     : $errors_404"
echo
echo "Top 3 IP addresses:"
awk '{print $1}' "$LOG" | sort | uniq -c | sort -rn | head -n 3 |
    awk '{printf "  %-16s %s requests\n", $2, $1}'
