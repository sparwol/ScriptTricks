#!/usr/bin/env python3
"""Checks a WordPress target for common backup/leftover copies of
wp-config.php that editors forget to delete after a migration or edit.

Usage: wp-backup-file-finder.py https://target.tld
"""
import sys

import requests

CANDIDATES = [
    "wp-config.php.bak", "wp-config.php.old", "wp-config.php.save",
    "wp-config.php~", "wp-config.php.swp", "wp-config.bak",
    "wp-config.php.orig", "wp-config.txt", "wp-config.php.1",
    ".wp-config.php.swp",
]


def main(base):
    for name in CANDIDATES:
        url = f"{base}/{name}"
        r = requests.get(url, timeout=10)
        if r.status_code == 200 and len(r.text) > 0:
            print(f"FOUND: {url} ({len(r.text)} bytes)")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} https://target.tld")
        sys.exit(1)
    main(sys.argv[1].rstrip("/"))
