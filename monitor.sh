#!/bin/bash

# Source all module files - each file defines a function
source cpu.sh
source memory.sh
source disk.sh
source processes.sh



# Array used to store the last 10 CPU readings for graph
cpu_history=()


#-----------Colors-------------#
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color/Default


#--------Colorize-------#
# Green  = below 50%
# Yellow = 50-79% 
# Red    = 80%+
colorize() {
    value=$1

    if [ "$value" -lt 50 ]; then
        echo -e "${GREEN}$value%${NC}"
    elif [ "$value" -lt 80 ]; then
        echo -e "${YELLOW}$value%${NC}"
    else
        echo -e "${RED}$value%${NC}"
    fi
}


# Draw bar - Outputs the progress bar for a given percentage
draw_bar() {
    percent=$1
    filled=$((percent / 2))   # scale to 50 chars
    empty=$((50 - filled))

    bar=""
    for ((i=0;i<filled;i++)); do bar+="█"; done
    for ((i=0;i<empty;i++)); do bar+=" "; done

    # Color based on usage
    if [ "$percent" -lt 50 ]; then
        color=$GREEN
    elif [ "$percent" -lt 80 ]; then
        color=$YELLOW
    else
        color=$RED
    fi

    echo -e "${color}|$bar| $percent%${NC}"
}


# Draw Graph - displays graph og CPU history
# 1 star = 2%
draw_graph() {
    history=("$@")

    echo "CPU History:"
    for value in "${history[@]}"; do
        bars=$((value / 2))
        line=""
        for ((i=0;i<bars;i++)); do line+="*"; done
        printf "%3d%% | %s\n" "$value" "$line"
    done
}


#------------MAIN LOOP------------#

while true
do
    clear

    echo "===== SYSTEM MONITOR ====="
    echo "Machine: $(hostname)"
    echo "Time: $(date)"
    echo ""

    # CPU
    cpu=$(get_cpu)
    cpu_history+=($cpu)
    if [ ${#cpu_history[@]} -gt 10 ]; then        #Cap history at 10 entires
        cpu_history=("${cpu_history[@]:1}")       #Start at index 1
    fi


    echo "CPU Usage:"
    draw_bar $cpu
    draw_graph "${cpu_history[@]:1}"
    echo ""


    # Memory
    read mem_percent mem_used mem_total <<< $(get_memory)

    echo "Memory Usage:"
    draw_bar $mem_percent
    echo "$mem_used MB / $mem_total MB"
    echo ""

    # Disk
    disk=$(get_disk)

    echo "Disk Usage:"
    draw_bar $disk
    echo ""

    # Processes
    echo "Top Processes:"

    get_processes
    echo ""

    echo "Uptime: $(uptime -p)" 
  
    sleep 2
done
