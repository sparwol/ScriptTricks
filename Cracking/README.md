# Cracking

Offline password-cracking helpers. Per the engagement-data rules elsewhere
in this tree, actual cracking runs on the isolated cracking server, never
on a box in the client's data path.

- `hash-identify.py` - rough regex-based guess at a hash's hashcat mode
  from its length/format, when hashid/name-that-hash aren't handy.
- `hashcat-wrapper.sh` - wrapper for the hashcat invocations I run most
  often (wordlist, wordlist+rules, mask), with consistent output-file naming.
