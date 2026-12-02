#!/usr/bin/env python3
"""Checks a domain against the HaveIBeenPwned "breaches for domain" API.
Reads the API key from the HIBP_API_KEY environment variable - never
hardcode it here (see this tree's existing dehashed-query.py key leaks for
why that's a hard rule).

Usage: HIBP_API_KEY=xxxx breach-check.py target.tld
"""
import os
import sys

import requests

API = "https://haveibeenpwned.com/api/v3/breaches"


def main(domain):
    api_key = os.environ.get("HIBP_API_KEY")
    if not api_key:
        print("Set HIBP_API_KEY in the environment first - this script will not prompt for "
              "or accept a key as an argument, so it never ends up in shell history or this file.")
        sys.exit(1)

    headers = {"hibp-api-key": api_key, "user-agent": "scripttricks-breach-check"}
    r = requests.get(API, params={"domain": domain}, headers=headers, timeout=10)
    if r.status_code == 404:
        print(f"No breaches on record for {domain}.")
        return
    r.raise_for_status()
    for breach in r.json():
        print(f"{breach['Name']} ({breach['BreachDate']}): {breach['DataClasses']}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: HIBP_API_KEY=xxxx {sys.argv[0]} target.tld")
        sys.exit(1)
    main(sys.argv[1])
