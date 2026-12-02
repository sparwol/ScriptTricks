#!/usr/bin/env python3
"""Decodes a JWT's header and payload without verifying the signature (it's
just base64url - no secret needed to read it), and flags the two most
common JWT misconfigurations: `alg: none` and HS256 (worth a weak-secret
brute-force attempt with hashcat -m 16500 or jwt_tool).

Usage: jwt-decode.py '<token>'
"""
import base64
import json
import sys


def b64url_decode(segment):
    padded = segment + "=" * (-len(segment) % 4)
    return base64.urlsafe_b64decode(padded)


def main(token):
    parts = token.split(".")
    if len(parts) < 2:
        print("Doesn't look like a JWT (need at least header.payload).")
        sys.exit(1)

    header = json.loads(b64url_decode(parts[0]))
    payload = json.loads(b64url_decode(parts[1]))

    print("== Header ==")
    print(json.dumps(header, indent=2))
    print("\n== Payload ==")
    print(json.dumps(payload, indent=2))

    alg = header.get("alg", "").lower()
    if alg == "none":
        print("\n[!] alg: none - server may accept an unsigned token with the signature stripped.")
    elif alg.startswith("hs"):
        print(f"\n[!] alg: {header.get('alg')} - symmetric signing, worth a weak-secret brute-force (hashcat -m 16500 / jwt_tool).")
    elif alg.startswith("rs") or alg.startswith("es"):
        print(f"\n[i] alg: {header.get('alg')} - asymmetric; check whether the server will also accept alg confusion (RS256 -> HS256 using the public key as the HMAC secret).")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} '<token>'")
        sys.exit(1)
    main(sys.argv[1])
