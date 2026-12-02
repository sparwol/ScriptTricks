# Mainframe (z/OS)

Reference notes and light recon tooling for engagements that include a
z/OS mainframe. This is a rare target for me, so it's weighted more toward
"what to check and how" than a deep script library - pair with NIST
SP 800-115 and the vendor's own RACF/ACF2/Top Secret hardening guides,
and expect to need an operator who actually knows the environment.

## Recon

- `find-mainframe-services.sh` - nmap sweep for the standard mainframe
  service ports: 23/992 (TN3270/TN3270S), 21 (FTP, often still anonymous-
  enabled on legacy systems), 8443 (z/OSMF).
- `ftp-anonymous-check.sh` - checks whether the mainframe's FTP server
  accepts anonymous login - still common on older z/OS builds and a direct
  path to dataset browsing if so.

## RACF enumeration cheat sheet (needs a TSO/ISPF session or RACF command
access under existing creds - not something this repo can automate blind)

```
LISTUSER <userid>                 - a user's profile, groups, attributes
LISTUSER <userid> AUTHORITY       - whether they hold SPECIAL/OPERATIONS/AUDITOR
SEARCH CLASS(USER) FILTER(SPECIAL) - every user with the RACF SPECIAL attribute
RLIST FACILITY * ALL              - FACILITY class profiles (often loosely controlled)
LISTDSD DATASET('SYS1.**') ALL    - dataset-level protection on core system libraries
```

Priority checks:
- Users with **SPECIAL** (RACF god-mode) who shouldn't need it.
- **UACC(READ)** or higher on `SYS1.*` libraries (APF-authorized load libs
  especially) - a writable APF library is close to full system compromise.
- Default/vendor-shipped userids (`IBMUSER`, `SYS1`, etc.) still active with
  default passwords.
- Surrogate/BPX.SUPERUSER or similar USS (Unix System Services) authority
  that lets a RACF user `su` to UID 0 inside USS.

## JCL / batch job notes

- A submitted JCL job runs under whatever userid is in the JOB card - if an
  operator or scheduler account's JCL is world-writable, that's an
  impersonation path (the job runs as them, not as you).
- Check PROCLIB and JOBLIB datasets for world-writable access the same way
  you'd check a Windows service binary path.
