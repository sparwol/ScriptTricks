#!/usr/bin/env bash
# Flags pods running privileged, with hostNetwork/hostPID/hostIPC, or with
# a hostPath mount to "/" - any of these makes a container-to-node escape
# straightforward once you have exec access to the pod.
set -uo pipefail

kubectl get pods --all-namespaces -o json 2>/dev/null > /tmp/k8s-pods.json
python3 - /tmp/k8s-pods.json <<'EOF'
import json
import sys

with open(sys.argv[1]) as f:
    data = json.load(f)

for pod in data.get("items", []):
    ns = pod["metadata"]["namespace"]
    name = pod["metadata"]["name"]
    spec = pod["spec"]
    flags = []
    if spec.get("hostNetwork"):
        flags.append("hostNetwork")
    if spec.get("hostPID"):
        flags.append("hostPID")
    if spec.get("hostIPC"):
        flags.append("hostIPC")
    for c in spec.get("containers", []):
        sc = c.get("securityContext") or {}
        if sc.get("privileged"):
            flags.append("privileged:" + c["name"])
    for v in (spec.get("volumes") or []):
        hp = v.get("hostPath")
        if hp and hp.get("path") in ("/", ""):
            flags.append("hostPath-root:" + v["name"])
    if flags:
        print(ns + "/" + name + ": " + ", ".join(flags))
EOF
rm -f /tmp/k8s-pods.json
