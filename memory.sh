#!/bin/bash

# Reports RAM usage with the 'free' command.

get_memory() {
    # Output in megabytes
    # awk takes from row 2 and prints the total and used RAM
   
    read total used <<< $(free -m | awk 'NR==2 {print $2, $3}')
    percent=$((100 * used / total))

    echo "$percent $used $total"
}
