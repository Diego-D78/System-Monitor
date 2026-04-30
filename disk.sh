#!/bin/bash

# Returns current disk usage percentage.
get_disk() {
    df -h / | awk 'NR==2 {print $5}' | sed 's/%//'
}

# sed used to remove the trailing numbers to avoid using floating point numbers.
