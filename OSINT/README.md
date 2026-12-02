# OSINT

Recon helpers for the passive/OSINT phase - subdomain and email discovery,
and a breach-check script that reads its API key from the environment
(never hardcode it - see the project-level warning about the leaked
`dehashed-query.py` keys elsewhere in this tree).

- `subdomain-enum.sh` - subfinder + amass passive mode, deduped to one list.
- `email-harvest.sh` - theHarvester wrapper across its usual public sources.
- `breach-check.py` - checks a domain/email against the HaveIBeenPwned API.
  Requires `HIBP_API_KEY` in the environment; refuses to run without it
  rather than prompting for a key to embed in the script.
