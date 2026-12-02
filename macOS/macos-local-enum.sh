#!/usr/bin/env bash
# Fast local macOS recon dump - identity, OS version, SIP/Gatekeeper/
# FileVault status, sudoers rights, non-Apple launch agents/daemons,
# installed configuration profiles.
set -uo pipefail
out="local-enum-$(hostname).txt"

{
  echo "== id / whoami =="; id; whoami
  echo; echo "== OS version =="; sw_vers
  echo; echo "== SIP status =="; csrutil status
  echo; echo "== Gatekeeper status =="; spctl --status
  echo; echo "== FileVault status =="; fdesetup status
  echo; echo "== sudo -l =="; sudo -ln 2>/dev/null
  echo; echo "== non-Apple LaunchAgents/Daemons =="
  for dir in /Library/LaunchAgents /Library/LaunchDaemons ~/Library/LaunchAgents; do
    [ -d "$dir" ] && grep -L "com.apple" "$dir"/*.plist 2>/dev/null
  done
  echo; echo "== installed configuration profiles =="
  profiles list 2>/dev/null
} > "$out"

echo "Wrote $out"
