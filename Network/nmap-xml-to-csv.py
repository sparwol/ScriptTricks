#!/usr/bin/env python3
"""Flatten an nmap XML report into a host,port,proto,state,service,version CSV.

Usage: nmap-xml-to-csv.py scan.xml > hosts.csv
"""
import csv
import sys
import xml.etree.ElementTree as ET


def main(xml_path):
    tree = ET.parse(xml_path)
    w = csv.writer(sys.stdout)
    w.writerow(["host", "port", "proto", "state", "service", "version"])
    for host in tree.findall("host"):
        addr_el = host.find("address")
        if addr_el is None:
            continue
        addr = addr_el.get("addr")
        ports = host.find("ports")
        if ports is None:
            continue
        for port in ports.findall("port"):
            state = port.find("state").get("state")
            svc = port.find("service")
            name = svc.get("name") if svc is not None else ""
            product = svc.get("product") if svc is not None else ""
            version = svc.get("version") if svc is not None else ""
            full_version = " ".join(filter(None, [product, version])).strip()
            w.writerow([addr, port.get("portid"), port.get("protocol"), state, name, full_version])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} scan.xml", file=sys.stderr)
        sys.exit(1)
    main(sys.argv[1])
