#!/usr/bin/env bash
# Baseline kubectl enum under whatever identity the current kubeconfig/
# service-account token grants - namespaces, pods, secret names (not
# values), and an explicit list of what we're actually allowed to do.
set -uo pipefail

echo "== current identity =="
kubectl auth whoami 2>/dev/null || kubectl config current-context

echo "== what can I do? =="
kubectl auth can-i --list

echo "== namespaces =="
kubectl get namespaces 2>/dev/null

echo "== pods (all namespaces) =="
kubectl get pods --all-namespaces 2>/dev/null

echo "== secret names (all namespaces, values not dumped here) =="
kubectl get secrets --all-namespaces 2>/dev/null

echo "== cluster roles bound to current identity (if allowed) =="
kubectl get clusterrolebindings -o wide 2>/dev/null
