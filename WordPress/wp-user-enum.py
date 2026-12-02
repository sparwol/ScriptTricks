#!/usr/bin/env python3
"""Enumerate WordPress usernames via the REST API, falling back to the
classic ?author=N redirect trick if the REST endpoint is disabled.

Usage: wp-user-enum.py https://target.tld
"""
import sys

import requests


def via_rest(base):
    users = []
    page = 1
    while True:
        r = requests.get(f"{base}/wp-json/wp/v2/users", params={"per_page": 100, "page": page}, timeout=10)
        if r.status_code != 200 or not r.json():
            break
        users.extend(u["slug"] for u in r.json())
        page += 1
    return users


def via_author_redirect(base, limit=25):
    users = []
    for uid in range(1, limit + 1):
        r = requests.get(f"{base}/?author={uid}", allow_redirects=False, timeout=10)
        loc = r.headers.get("Location", "")
        if "/author/" in loc:
            users.append(loc.rstrip("/").rsplit("/", 1)[-1])
    return users


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} https://target.tld")
        sys.exit(1)
    base = sys.argv[1].rstrip("/")
    found = via_rest(base) or via_author_redirect(base)
    print("\n".join(found) if found else "No usernames found via REST API or author redirect.")
