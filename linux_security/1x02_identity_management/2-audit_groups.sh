#!/bin/bash

awk -F: '$3 >= 1000 {print $1}' "$1" | while read -r username
do
    for group in disk docker shadow
    do
        if id -nG "$username" | tr ' ' '\n' | grep -qx "$group"; then
            echo "$username:$group"
        fi
    done
done
