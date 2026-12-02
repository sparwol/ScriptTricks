#!/usr/bin/env python3
"""Checks a URL's response headers against the usual security-header
checklist and prints what's missing - the kind of finding that's easy to
forget to screenshot by hand across a dozen hosts.

Usage: security-headers-check.py https://target.tld
"""
import sys

import requests

EXPECTED = {
    "Strict-Transport-Security": "missing - HSTS not enforced",
    "Content-Security-Policy": "missing - no CSP",
    "X-Content-Type-Options": "missing (expected 'nosniff')",
    "X-Frame-Options": "missing - clickjacking not mitigated (unless CSP frame-ancestors is set)",
    "Referrer-Policy": "missing",
    "Permissions-Policy": "missing",
}


def main(url):
    r = requests.get(url, timeout=10)
    print(f"{url} -> HTTP {r.status_code}\n")
    for header, note in EXPECTED.items():
        if header in r.headers:
            print(f"[OK]      {header}: {r.headers[header]}")
        else:
            print(f"[MISSING] {header} - {note}")
    server = r.headers.get("Server")
    powered = r.headers.get("X-Powered-By")
    if server:
        print(f"\n[INFO] Server header leaks: {server}")
    if powered:
        print(f"[INFO] X-Powered-By leaks: {powered}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} https://target.tld")
        sys.exit(1)
    main(sys.argv[1])
