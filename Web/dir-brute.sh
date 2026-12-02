#!/usr/bin/env bash
# ffuf wrapper with the wordlist/extension set I use by default.
# Usage: dir-brute.sh <https://target.tld> [wordlist]
set -euo pipefail

target="$1"
wordlist="${2:-/usr/share/seclists/Discovery/Web-Content/raft-medium-directories.txt}"

ffuf -u "${target%/}/FUZZ" \
     -w "$wordlist" \
     -e .php,.asp,.aspx,.jsp,.html,.bak,.zip \
     -mc 200,204,301,302,307,401,403 \
     -t 40 \
     -o "ffuf-$(basename "${target%/}").json" -of json
