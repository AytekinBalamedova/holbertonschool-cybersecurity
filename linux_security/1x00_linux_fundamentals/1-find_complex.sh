#!/bin/bash
find /var/log -type f -mtime 7 -size +1M ! -name "*.gz" 2>/dev/null
