#!/usr/bin/env bash
# Finds cron jobs (system crontab + /etc/cron.d) whose target script is
# writable by the current user - a reliable path to root if root's cron
# runs it on the next tick.
set -uo pipefail

for cronfile in /etc/crontab /etc/cron.d/*; do
  [ -f "$cronfile" ] || continue
  grep -oE '(/[^ ]+\.sh|/[^ ]+\.py)' "$cronfile" 2>/dev/null
done | sort -u | while read -r script; do
  [ -w "$script" ] 2>/dev/null && echo "WRITABLE (cron target): $script"
done
