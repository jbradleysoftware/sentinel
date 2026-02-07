#!/bin/bash

set -euo pipefail

BASEDIR="$(cd "$(dirname "$0")/.." && pwd)"

BASELINE="$BASEDIR/integrity/etc.sha256"
CURRENT="$BASEDIR/integrity/etc_current.sha256"
LOG="$BASEDIR/logs/sentinel.log"

mkdir -p integrity logs

echo "INTEGRITY CHECK START: $(date)" >> "$LOG"

if [ ! -f "$BASELINE" ]; then
    echo "Baseline not found. Creating baseline..." >> "$LOG"
    sudo find /etc -type f \
      ! -path "/etc/ssh/ssh_host_*" \
      ! -path "/etc/NetworkManager/system-connections/*" \
      ! -path "/etc/cups/subscription.conf*" \
      ! -path "/etc/ld.so.cache" \
      ! -path "/etc/mtab" \
      ! -path "/etc/resolv.conf" \
      ! -path "/etc/hosts" \
      ! -path "/etc/hostname" \
      ! -path "/etc/machine-id" \
      ! -path "/etc/adjtime" \
      -exec sha256sum {} \; | sort > "$BASELINE" 
    
    echo "Baseline created successfully." >> "$LOG"
    echo "INTEGRITY CHECK END: $(date)" >> "$LOG"
    echo "________________________________________" >> "$LOG"
    exit 0
fi

sudo find /etc -type f \
  ! -path "/etc/ssh/ssh_host_*" \
  ! -path "/etc/NetworkManager/system-connections/*" \
  ! -path "/etc/cups/subscription.conf*" \
  ! -path "/etc/ld.so.cache" \
  ! -path "/etc/mtab" \
  ! -path "/etc/resolv.conf" \
  ! -path "/etc/hosts" \
  ! -path "/etc/hostname" \
  ! -path "/etc/machine-id" \
  ! -path "/etc/adjtime" \
  -exec sha256sum {} \; | sort > "$CURRENT" 

if diff -q "$BASELINE" "$CURRENT" >/dev/null; then
    echo "OK: No integrity changes detected" >> "$LOG"
else
    echo "ALERT: Integrity changes detected in /etc" >> "$LOG"
    diff "$BASELINE" "$CURRENT" >> "$LOG"
fi

echo "INTEGRITY CHECK END: $(date)" >> "$LOG"
echo "________________________________________" >> "$LOG"
