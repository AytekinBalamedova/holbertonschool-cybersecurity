#!/bin/bash

while IFS=: read -r username password uid gid info home shell
do
    if [ "$uid" -ge 1000 ]; then
        for group in disk docker shadow
        do
            if id -nG "$username" | tr ' ' '\n' | grep -qx "$group"; then
                echo "$username:$group"
            fi
        done
    fi
done < "$1"

