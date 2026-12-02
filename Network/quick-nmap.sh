#!/usr/bin/env bash
# Standard scan-profile wrapper so I stop retyping the same nmap flags.
# Usage: quick-nmap.sh <target> <quick|full|udp|vuln>
set -euo pipefail

target="$1"
profile="${2:-quick}"
outdir="nmap-$(echo "$target" | tr '/.' '_')"
mkdir -p "$outdir"

case "$profile" in
  quick) nmap -Pn -T4 -oA "$outdir/quick" "$target" ;;
  full)  nmap -Pn -T4 -p- -oA "$outdir/full" "$target" ;;
  udp)   nmap -Pn -sU -T4 --top-ports 200 -oA "$outdir/udp" "$target" ;;
  vuln)  nmap -Pn -T4 -sV --script vuln -oA "$outdir/vuln" "$target" ;;
  *) echo "Unknown profile: $profile (quick|full|udp|vuln)"; exit 1 ;;
esac
