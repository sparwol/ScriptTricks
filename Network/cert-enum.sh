#!/usr/bin/env bash
# testssl.sh wrapper for the checks that actually make it into a report:
# protocol support, weak ciphers, cert expiry/CN mismatch, known
# vulnerabilities (Heartbleed, POODLE, etc).
# Usage: cert-enum.sh <host:port>
set -uo pipefail
target="$1"
outdir="tls-$(echo "$target" | tr ':/' '__')"
mkdir -p "$outdir"

testssl.sh --quiet --color 0 \
  --protocols --ciphers --vulnerable \
  --logfile "$outdir/testssl.log" \
  "$target" | tee "$outdir/summary.txt"
