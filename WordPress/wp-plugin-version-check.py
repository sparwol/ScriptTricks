#!/usr/bin/env python3
"""Pull version strings out of readme.txt for a list of candidate plugin
slugs - cheap way to check a target against a known-vulnerable-plugin list
without a full WPScan run.

Usage: wp-plugin-version-check.py https://target.tld plugins.txt
(plugins.txt = one plugin slug per line, e.g. "contact-form-7")
"""
import re
import sys

import requests


def check(base, slug):
    url = f"{base}/wp-content/plugins/{slug}/readme.txt"
    r = requests.get(url, timeout=10)
    if r.status_code != 200:
        return None
    m = re.search(r"Stable tag:\s*([\w.\-]+)", r.text, re.I)
    return m.group(1) if m else "found (version unknown)"


if __name__ == "__main__":
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} https://target.tld plugins.txt")
        sys.exit(1)
    base = sys.argv[1].rstrip("/")
    with open(sys.argv[2]) as f:
        slugs = [line.strip() for line in f if line.strip()]
    for slug in slugs:
        version = check(base, slug)
        if version:
            print(f"{slug}: {version}")
