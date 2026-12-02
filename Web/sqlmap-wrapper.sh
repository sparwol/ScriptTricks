#!/usr/bin/env bash
# sqlmap with the flags I always set anyway, so a copy-paste typo doesn't
# silently change scan aggressiveness mid-engagement. Scope the URL/request
# file yourself - this does not discover targets on its own.
# Usage: sqlmap-wrapper.sh <url> [extra sqlmap args...]
set -euo pipefail

url="$1"; shift || true

sqlmap -u "$url" \
  --batch \
  --risk=1 --level=1 \
  --random-agent \
  --output-dir="sqlmap-$(date +%Y%m%d-%H%M%S)" \
  "$@"
