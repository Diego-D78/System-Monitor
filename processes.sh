!#/bin/bash

get_processes() {
	ps aux --sort=-%cpu | awk 'NR<=6 {print $1, $2, $3, $11}'
}

