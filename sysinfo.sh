#!/usr/bin/env bash
# sysinfo.sh - print basic system information.
# Author: Adarsh Singh
# Output is shown on screen AND saved to sysinfo_YYYY-MM-DD.txt (bonus).

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
OUTFILE="$SCRIPT_DIR/sysinfo_$(date +%F).txt"

{
    echo "========== System Info =========="
    echo "Hostname       : $(hostname)"
    echo "Date & Time    : $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Logged-in user : $(whoami)"
    echo
    echo "---------- Disk usage of / ----------"
    df -h /
    echo
    echo "---------- Memory usage ----------"
    free -h
    echo
    echo "---------- Top 5 processes by memory ----------"
    ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -n 6
} | tee "$OUTFILE"

echo
echo "Saved to $OUTFILE"
