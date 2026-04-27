#!/bin/bash

get_memory() {
    read total used <<< $(free -m | awk 'NR==2 {print $2, $3}')
    percent=$((100 * used / total))

    echo "$percent $used $total"
}

