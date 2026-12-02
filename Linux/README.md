# Linux

Local enumeration and privesc-check scripts for Linux targets. These are the
"first five minutes" checklist in script form, not a replacement for
linpeas/LinEnum - run one of those too on anything that matters.

- `linux-local-enum.sh` - identity, kernel/OS, network, sudo rights, cron,
  SUID/SGID, world-writable files, listening sockets, all dumped to one file.
- `find-suid-sgid.sh` - just the SUID/SGID binary list, to check against
  https://gtfobins.github.io by hand.
- `cron-writable-check.sh` - flags cron job targets (system + `/etc/cron.d`)
  that the current user can write to - usually a direct path to root.
- `find-private-keys.sh` - hunts common locations for unencrypted SSH/other
  private keys left on disk.
