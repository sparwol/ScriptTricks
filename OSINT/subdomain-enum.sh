#!/usr/bin/env bash
# Passive subdomain enum via subfinder + amass, deduped into one list.
# Usage: subdomain-enum.sh target.tld
set -euo pipefail
domain="$1"
out="subdomains-${domain}.txt"

subfinder -d "$domain" -silent > /tmp/subfinder-out.txt 2>/dev/null || true
amass enum -passive -d "$domain" -o /tmp/amass-out.txt 2>/dev/null || true

cat /tmp/subfinder-out.txt /tmp/amass-out.txt 2>/dev/null | sort -u > "$out"
echo "Wrote $out ($(wc -l < "$out") unique hosts)"
