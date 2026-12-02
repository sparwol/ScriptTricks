#!/usr/bin/env bash
# Wraps the enum4linux-ng + smbclient one-two punch I run against every SMB
# host: null-session enum, share list, then anonymous-access check on each
# share found.
# Usage: smb-enum.sh <target>
set -uo pipefail
target="$1"

echo "== enum4linux-ng =="
enum4linux-ng -A "$target" 2>/dev/null || echo "enum4linux-ng not installed or failed"

echo "== smbclient share list (anonymous) =="
smbclient -L "//$target" -N 2>/dev/null

echo "== testing anonymous read on each share =="
smbclient -L "//$target" -N 2>/dev/null | awk '/Disk/{print $1}' | while read -r share; do
  echo "--- $share ---"
  smbclient "//$target/$share" -N -c 'ls' 2>&1 | head -5
done
