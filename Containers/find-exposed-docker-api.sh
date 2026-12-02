#!/usr/bin/env bash
# Checks a target/range for an unauthenticated Docker Engine API on the
# standard 2375 (plaintext) / 2376 (TLS) ports - if it answers without
# creds, it's full remote container control (mount host /, spawn root shell).
# Usage: find-exposed-docker-api.sh <target-or-cidr>
set -uo pipefail
target="$1"

for host in $(nmap -p 2375,2376 --open -oG - "$target" | awk '/\/open\//{print $2}'); do
  echo "== $host =="
  curl -s --max-time 5 "http://$host:2375/version" && echo " <- unauthenticated 2375 API"
done
