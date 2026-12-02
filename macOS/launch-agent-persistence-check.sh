#!/usr/bin/env bash
# Lists non-Apple LaunchAgents/LaunchDaemons and checks whether the binary
# each one points at is actually code-signed - an unsigned binary launched
# at every login/boot is worth a much closer look.
set -uo pipefail

for dir in /Library/LaunchAgents /Library/LaunchDaemons "$HOME/Library/LaunchAgents"; do
  [ -d "$dir" ] || continue
  for plist in "$dir"/*.plist; do
    [ -f "$plist" ] || continue
    label=$(basename "$plist" .plist)
    [[ "$label" == com.apple.* ]] && continue
    program=$(/usr/libexec/PlistBuddy -c "Print :Program" "$plist" 2>/dev/null \
      || /usr/libexec/PlistBuddy -c "Print :ProgramArguments:0" "$plist" 2>/dev/null)
    [ -z "$program" ] && continue
    sig=$(codesign -dv "$program" 2>&1 | grep -c "not signed" || true)
    status="signed"
    [ "$sig" -gt 0 ] && status="UNSIGNED"
    echo "$label -> $program [$status]"
  done
done
