#!/bin/bash

get_processes() {
    echo "USER   PID   %CPU   COMMAND"
    ps aux --sort=-%cpu | awk 'NR<=6 {printf "%-6s %-6s %-6s %s\n", $1, $2, $3, $11}'
}


