#!/usr/bin/env bash
# Wraps the three hashcat invocations I actually run: plain wordlist,
# wordlist+rules, and mask attack. Consistent --outfile naming so results
# from different runs don't clobber each other.
# Usage: hashcat-wrapper.sh <mode> <hashfile> <hashcat-mode-number> [wordlist|mask] [rules-file]
#   mode: wordlist | rules | mask
set -euo pipefail

attack="$1"; hashfile="$2"; hcmode="$3"
out="cracked-$(basename "$hashfile")-$(date +%Y%m%d-%H%M%S).txt"

case "$attack" in
  wordlist)
    wordlist="${4:?wordlist path required}"
    hashcat -m "$hcmode" -a 0 "$hashfile" "$wordlist" --outfile "$out"
    ;;
  rules)
    wordlist="${4:?wordlist path required}"
    rules="${5:-/usr/share/hashcat/rules/best64.rule}"
    hashcat -m "$hcmode" -a 0 "$hashfile" "$wordlist" -r "$rules" --outfile "$out"
    ;;
  mask)
    mask="${4:?mask string required, e.g. ?u?l?l?l?l?d?d}"
    hashcat -m "$hcmode" -a 3 "$hashfile" "$mask" --outfile "$out"
    ;;
  *)
    echo "Usage: $0 <wordlist|rules|mask> <hashfile> <hashcat-mode> [wordlist|mask] [rules]"
    exit 1
    ;;
esac

echo "Cracked (if any) written to $out"
