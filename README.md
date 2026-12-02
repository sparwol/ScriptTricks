# ScriptTricks
These are various scripts I use for network troubleshooting, administration, enumeration, and pentesting.

## Areas

- [`ActiveDirectory/`](ActiveDirectory/) — AD enumeration/admin scripts (last logon audit, WinRM enablement, Kerberoast/AS-REP-roast candidate finders, unconstrained delegation, GPP cpassword hunt, security checks)
- [`AWS/`](AWS/) — IAM enumeration and public-S3-bucket checks
- [`Azure/`](Azure/) — Azure AD/Entra tenant enum, open storage container finder, over-privileged role audit
- [`Linux/`](Linux/) — local Linux enumeration and privesc-check scripts (SUID/SGID, writable cron targets, private key hunt)
- [`LOLBAS/`](LOLBAS/) — living-off-the-land binary/admin-tool abuse notes (proxied execution, proxied download, "expected behavior" tricks with PsExec/WMIC/sc.exe/etc.), scripts to check what's available/being watched, plus detection notes for the client-facing side
- [`Network/`](Network/) — nmap scan-profile wrapper, host discovery sweep, nmap XML → CSV parser
- [`Windows/`](Windows/) — compiled helper tools (PsExec-adjacent utilities, packet capture, YARA) plus local enum/privesc-check scripts
- [`WordPress/`](WordPress/) — WordPress-specific exploitation/enumeration scripts
