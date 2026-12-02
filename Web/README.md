# Web

General web application testing helpers that aren't CMS-specific (see
`../WordPress/` for that). Wraps tools I already have installed rather than
reimplementing them.

- `dir-brute.sh` - ffuf wrapper with a sane default wordlist/extension set.
- `security-headers-check.py` - flags missing/weak security headers (CSP,
  HSTS, X-Frame-Options, etc.) on a target URL.
- `jwt-decode.py` - decodes a JWT's header/payload without verifying the
  signature, and flags `alg: none` / weak-secret-prone HS256 tokens.
- `sqlmap-wrapper.sh` - sqlmap with the batch/risk/level flags I always set
  anyway, so a copy-paste typo doesn't change scan behavior mid-engagement.
