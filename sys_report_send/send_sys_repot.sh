#!/bin/bash

# ================================
# System Health Report Script
# ================================

# Change this to your email
TO_EMAIL="guruprasadpanda4646@gmail.com"

# Temporary file for the report
REPORT="/tmp/system_health_$(date '+%Y-%m-%d_%H-%M-%S').txt"

# Collecting system info
{
    echo "==============================="
    echo "   System Health Report"
    echo "==============================="
    echo "Hostname    : $(hostname)"
    echo "Date        : $(date)"
    echo

    echo "---- Uptime ----"
    uptime
    echo

    echo "---- Disk Usage ----"
    df -h
    echo

    echo "---- Memory Usage ----"
    free -m
    echo

    echo "---- Top 5 Processes (by memory) ----"
    ps aux --sort=-%mem | head -n 6
    echo

    echo "---- Top 5 Processes (by CPU) ----"
    ps aux --sort=-%cpu | head -n 6
    echo
} > "$REPORT"

# Sending the report via email
mail -s "System Health Report - $(hostname)" "$TO_EMAIL" < "$REPORT"

# Optional: clean up the temp file
rm -f "$REPORT"
