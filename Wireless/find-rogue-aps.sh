#!/usr/bin/env bash
# Diffs a fresh airodump-ng scan against a client-provided CSV of authorized
# BSSIDs (one BSSID per line, case-insensitive) and prints anything seen in
# the air that isn't on the list - candidate rogue/evil-twin APs.
# Usage: find-rogue-aps.sh <monitor-iface> <authorized-bssids.txt> [scan-seconds]
set -euo pipefail

iface="$1"; allowlist="$2"; seconds="${3:-30}"
scan_out="rogue-ap-scan"

timeout "$seconds" airodump-ng -w "$scan_out" --output-format csv "$iface" >/dev/null 2>&1 || true

awk -F',' 'NR>2 && $1 ~ /:/ {print tolower($1)}' "${scan_out}-01.csv" 2>/dev/null | sed 's/ *//g' | sort -u > /tmp/seen-bssids.txt
tr 'A-Z' 'a-z' < "$allowlist" | sort -u > /tmp/allowed-bssids.txt

echo "== Unauthorized BSSIDs seen =="
comm -23 /tmp/seen-bssids.txt /tmp/allowed-bssids.txt
