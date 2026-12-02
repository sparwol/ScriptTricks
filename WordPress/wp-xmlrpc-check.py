#!/usr/bin/env python3
"""Checks whether xmlrpc.php is reachable and lists the methods it exposes
via system.listMethods - tells you up front whether pingback-based
amplification/brute-force (wp-xmlrpc-brute.py) is even worth attempting.

Usage: wp-xmlrpc-check.py https://target.tld
"""
import sys

import requests

PAYLOAD = """<?xml version="1.0"?>
<methodCall><methodName>system.listMethods</methodName><params></params></methodCall>"""


def main(base):
    url = f"{base}/xmlrpc.php"
    r = requests.post(url, data=PAYLOAD, headers={"Content-Type": "text/xml"}, timeout=10)
    if r.status_code != 200 or "<methodResponse>" not in r.text:
        print(f"xmlrpc.php not usable at {url} (status {r.status_code})")
        return
    methods = [line.split("<string>")[1].split("</string>")[0] for line in r.text.splitlines() if "<string>" in line]
    print(f"xmlrpc.php is live at {url} ({len(methods)} methods exposed)")
    if "pingback.ping" in methods:
        print("pingback.ping is enabled - SSRF/amplification/brute-force via pingback is possible.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} https://target.tld")
        sys.exit(1)
    main(sys.argv[1].rstrip("/"))
