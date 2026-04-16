!/bin/bash

get_disk() {
	disk_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

	echo $disk_usage
}
