#!/bin/bash
grep -i "$2" "$1" | awk -F'"' '{split($1,a," "); sub(/\]$/, "", a[5]); print substr(a[4],2) " " a[5] "," a[1]}' | sort -t',' -k2,2 > "$3"
