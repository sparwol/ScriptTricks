# Database

Default/weak-credential checks against exposed database services, plus a
quick MSSQL enum for anything reachable with a working set of creds.

- `mysql-default-creds.sh` - tries a short common-defaults list against a
  reachable MySQL/MariaDB instance.
- `postgres-default-creds.sh` - same idea for PostgreSQL.
- `mssql-enum.ps1` - once you have working creds, pulls server/version info
  and checks whether `xp_cmdshell` is enabled (and can be enabled) for
  command execution via the DB link.
