#!/bin/bash

get_disk() {
    df -h / | awk 'NR==2 {print $5}' | sed 's/%//'
}

