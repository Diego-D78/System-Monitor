#!/bin/bash

get_cpu() {
    # First snapshot
    read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat
    idle1=$idle
    total1=$((user + nice + system + idle + iowait + irq + softirq + steal))

    sleep 1

    # Second snapshot
    read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat
    idle2=$idle
    total2=$((user + nice + system + idle + iowait + irq + softirq + steal))

    # Differences
    total_diff=$((total2 - total1))
    idle_diff=$((idle2 - idle1))

    # Prevent divide-by-zero
    if [ "$total_diff" -le 0 ]; then
        echo 1
        return
    fi

    # Use awk for precision (IMPORTANT FIX)
    cpu_usage=$(awk "BEGIN {printf \"%.1f\", (100 * ($total_diff - $idle_diff) / $total_diff)}")

    echo "$cpu_usage"
}
