#!/bin/bash

#---------Get CPU---------#
# Calculates CPU usage by reading /proc/stat twice with 1s gap

get_cpu() {
    # First sample - Read first line of /proc/stat
    read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat


    # Sum of all feilds
    total1=$((user + nice + system + idle + iowait + irq + softirq + steal))
  
  
    # Total idle time 
    idle1=$((idle + iowait))

     sleep 1


    # Second sample
    read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat

    total2=$((user + nice + system + idle + iowait + irq + softirq + steal))
    idle2=$((idle + iowait))

    total_diff=$((total2 - total1))
    idle_diff=$((idle2 - idle1))

    
    # Avoids dividing by zero/ Fail safe
    if [ "$total_diff" -le 0 ]; then
        echo 0
        return
    fi


    # awk had to be used becausre bash does not support floating point math
    awk "BEGIN {
        cpu = 100 * ($total_diff - $idle_diff) / $total_diff;
        printf \"%d\", cpu;
    }"
}
