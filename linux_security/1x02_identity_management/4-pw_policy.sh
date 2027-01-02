#!/bin/bash

package="$1"
config="$2"

if ! dpkg -s "$package" >/dev/null 2>&1; then
    apt-get update
    apt-get install -y "$package"
fi

if ! grep -q "pam_pwquality.so" "$config"; then
    sed -i '/pam_unix.so/i password requisite pam_pwquality.so retry=3 minlen=12 minclass=3' "$config"
else
    sed -i '/pam_pwquality.so/c\password requisite pam_pwquality.so retry=3 minlen=12 minclass=3' "$config"
fi
