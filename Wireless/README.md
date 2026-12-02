# Wireless

Scripts for the wireless assessment workflow: monitor mode -> capture ->
crack, plus a rogue-AP check against a client-provided inventory.

- `enable-monitor-mode.sh` - puts an adapter into monitor mode via airmon-ng
  and kills the processes that fight with it (NetworkManager, wpa_supplicant).
- `capture-handshake.sh` - airodump-ng wrapper targeting one BSSID/channel,
  with an optional deauth burst via aireplay-ng to force a handshake.
- `crack-handshake.sh` - hashcat wrapper for WPA/WPA2 handshakes (mode 22000)
  and PMKID (same mode, different capture path).
- `find-rogue-aps.sh` - diffs a fresh airodump-ng scan against a client-
  provided CSV of authorized BSSIDs/SSIDs and prints anything unexpected.

Monitor mode and deauth are disruptive - only run these within the agreed
wireless-assessment window and against in-scope SSIDs/BSSIDs.
