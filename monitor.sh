#!/bin/bash

source cpu.sh
source disk.sh
source processes.sh

draw_bar() {
	percent=$1
	filled=$((percent / 10))
	empty=$((10 - filled))

	bar=""
	for ((i=0;i<filled;i++)); do bar+="#"; done
	for ((i=0;i<empty;i++)); do bar+="-"; done

	echo "[$bar] $percent%"
}

	while true
	do
	clear
 	
	echo "===== SYSTEM MONITOR ======"
	echo ""
	
	# cpu
	cpu=$(get_cpu)
	echo "CPU Usage:"
	draw_bar $cpu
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
	echo "Refresing"
	sleep 2
done



