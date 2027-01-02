#!/bin/bash

config="$1"

if [ -z "$config" ] || [ ! -f "$config" ]; then
    echo "Error: Configuration file not found."
    exit 1
fi

backup=$(mktemp)
temp=$(mktemp)

cp -p "$config" "$backup"

awk '
BEGIN {
    print "PermitRootLogin no"
    print "PasswordAuthentication no"
    print "PubkeyAuthentication yes"
}

/^[[:space:]]*(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)[[:space:]]/ {
    next
}

{ print }
' "$config" > "$temp"

cat "$temp" > "$config"

if sshd -t -f "$config"; then
    systemctl reload ssh
    rm -f "$backup" "$temp"
else
    cat "$backup" > "$config"
    rm -f "$backup" "$temp"
    echo "SSH configuration invalid. Changes reverted."
    exit 1
fi
