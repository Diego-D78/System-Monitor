#!/bin/bash

get_cpu() {
    # First sample
    read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat

    total1=$((user + nice + system + idle + iowait + irq + softirq + steal))
    idle1=$((idle + iowait))

     sleep 2

    # Second sample
    read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat

    total2=$((user + nice + system + idle + iowait + irq + softirq + steal))
    idle2=$((idle + iowait))

    total_diff=$((total2 - total1))
    idle_diff=$((idle2 - idle1))

    if [ "$total_diff" -le 0 ]; then
        echo 0
        return
    fi

    
    awk "BEGIN {
        cpu = 100 * ($total_diff - $idle_diff) / $total_diff;
        printf \"%d\", cpu;
    }"
}
