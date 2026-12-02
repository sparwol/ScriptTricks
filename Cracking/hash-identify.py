#!/usr/bin/env python3
"""Rough regex-based guess at a hash's hashcat mode, for when hashid/
name-that-hash aren't installed. Not authoritative - confirm with a real
identifier tool before committing to a long cracking run.

Usage: hash-identify.py '<hash>'
"""
import re
import sys

PATTERNS = [
    (r"^\$1\$", 500, "MD5 (Unix crypt)"),
    (r"^\$2[aby]\$", 3200, "bcrypt"),
    (r"^\$5\$", 7400, "sha256crypt"),
    (r"^\$6\$", 1800, "sha512crypt"),
    (r"^\$krb5tgs\$23\$", 13100, "Kerberos 5 TGS-REP (Kerberoast)"),
    (r"^\$krb5asrep\$23\$", 18200, "Kerberos 5 AS-REP (AS-REP roast)"),
    (r"^[a-f0-9]{32}$", 0, "MD5 (raw, mode 0) or NTLM (mode 1000) - same length, context decides"),
    (r"^[a-f0-9]{40}$", 100, "SHA1 (raw)"),
    (r"^[a-f0-9]{64}$", 1400, "SHA256 (raw)"),
    (r"^[a-f0-9]{128}$", 1700, "SHA512 (raw)"),
    (r"^.{32}:[a-f0-9]{48}$", 5600, "NetNTLMv2"),
    (r"^WPA\*", 22000, "WPA-PBKDF2/PMKID (hashcat 22000 format)"),
]


def main(h):
    h = h.strip()
    hits = [(mode, name) for pattern, mode, name in PATTERNS if re.match(pattern, h, re.I)]
    if not hits:
        print("No pattern matched - try hashid/name-that-hash for a second opinion.")
        return
    for mode, name in hits:
        print(f"-m {mode}  {name}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} '<hash>'")
        sys.exit(1)
    main(sys.argv[1])
