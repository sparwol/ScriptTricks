#!/usr/bin/env bash
# Fast local Linux enum dump - identity, kernel/OS, network, sudo rights,
# cron, SUID/SGID binaries, world-writable files, listening sockets. Not a
# replacement for linpeas/LinEnum, just the first-five-minutes checklist.
set -uo pipefail

out="local-enum-$(hostname).txt"

{
  echo "== id / whoami =="; id; whoami
  echo; echo "== kernel/os =="; uname -a; cat /etc/os-release 2>/dev/null
  echo; echo "== network =="; ip a 2>/dev/null || ifconfig -a
  echo; echo "== sudo -l =="; sudo -ln 2>/dev/null
  echo; echo "== cron =="
  cat /etc/crontab 2>/dev/null
  ls -la /etc/cron.* 2>/dev/null
  crontab -l 2>/dev/null
  echo; echo "== SUID/SGID binaries =="
  find / -xdev \( -perm -4000 -o -perm -2000 \) -type f 2>/dev/null
  echo; echo "== world-writable files outside /tmp =="
  find / -xdev -writable -type f ! -path '/tmp/*' ! -path '/proc/*' 2>/dev/null
  echo; echo "== listening sockets =="
  ss -tulnp 2>/dev/null || netstat -tulnp 2>/dev/null
} > "$out"

echo "Wrote $out"
