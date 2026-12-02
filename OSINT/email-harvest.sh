#!/usr/bin/env bash
# theHarvester wrapper across its usual public sources - starting point for
# a phishing-pretext or password-spray username list, not a deliverable by
# itself.
# Usage: email-harvest.sh target.tld
set -euo pipefail
domain="$1"

theHarvester -d "$domain" -b all -f "harvest-${domain}"
echo "Wrote harvest-${domain}.json / .html"
