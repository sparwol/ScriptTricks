# ScriptTricks
These are various scripts I use for network troubleshooting, administration, enumeration, and pentesting.

## Areas

- [`ActiveDirectory/`](ActiveDirectory/) — AD enumeration/admin scripts: last logon audit, WinRM enablement, Kerberoast/AS-REP-roast candidate finders, unconstrained delegation, GPP cpassword hunt, domain trust enum, LAPS password reader, AdminSDHolder stale-ACL finder, remote spooler check
- [`AWS/`](AWS/) — IAM enum, public S3 bucket checker, public EBS-snapshot/AMI finder, Lambda execution-role audit
- [`Azure/`](Azure/) — Azure AD/Entra tenant enum, open storage container finder, over-privileged role audit, Key Vault access-policy dump, guest-user privileged-role finder, anonymous Function App finder
- [`Containers/`](Containers/) — Docker host enum, exposed Docker API scanner, container-escape checklist
- [`Cracking/`](Cracking/) — hash-mode identifier, hashcat wrapper (wordlist/rules/mask)
- [`Database/`](Database/) — MySQL/PostgreSQL default-creds checks, MSSQL enum + xp_cmdshell check
- [`Kubernetes/`](Kubernetes/) — cluster enum, privileged-pod finder, service-account token dump, anonymous API-access check
- [`Linux/`](Linux/) — local enumeration and privesc-check scripts: SUID/SGID, writable cron targets, private key hunt, docker-group/socket check, Linux capabilities, NFS no_root_squash
- [`LOLBAS/`](LOLBAS/) — living-off-the-land binary/admin-tool abuse notes (proxied execution, proxied download, "expected behavior" tricks with PsExec/WMIC/sc.exe/etc.), scripts to check what's available/being watched/allowed (AppLocker), process-tree snapshotting, plus detection notes for the client-facing side
- [`macOS/`](macOS/) — local enum, SIP/Gatekeeper/FileVault status check, plaintext-secret hunt, LaunchAgent/Daemon persistence check
- [`Mainframe/`](Mainframe/) — z/OS recon notes (RACF/JCL cheat sheet) plus a service-port sweep and anonymous-FTP check
- [`Network/`](Network/) — nmap scan-profile wrapper, host discovery sweep, nmap XML → CSV parser, SNMP/SMB enum, TLS/cert check
- [`OSINT/`](OSINT/) — subdomain enum, email harvesting, HaveIBeenPwned domain breach check
- [`Web/`](Web/) — directory brute-force, security-header check, JWT decoder, sqlmap wrapper
- [`Windows/`](Windows/) — compiled helper tools (PsExec-adjacent utilities, packet capture, YARA) plus local enum/privesc-check scripts: unquoted service paths, AlwaysInstallElevated, stored credentials, writable service binaries, portproxy wrapper
- [`Wireless/`](Wireless/) — monitor-mode setup, handshake capture (+ optional deauth), hashcat cracking, rogue-AP finder
- [`WordPress/`](WordPress/) — username enum, plugin version check, backup-file finder, xmlrpc.php check, plus the original XML-RPC brute-forcer
