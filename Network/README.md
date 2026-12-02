# Network

General network discovery/scanning helpers that aren't specific to AD,
Azure, or a particular web stack.

- `host-discovery.sh` - lightweight live-host sweep for a CIDR, before a full
  port scan.
- `quick-nmap.sh` - wrapper around the handful of nmap scan profiles I
  actually use (quick / full / udp / vuln-script), so I stop retyping flags.
- `nmap-xml-to-csv.py` - flattens an nmap XML report into a host/port/service
  CSV for dropping straight into a findings tracker or report table.
