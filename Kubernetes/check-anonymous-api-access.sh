#!/usr/bin/env bash
# Tests whether the Kubernetes API server answers unauthenticated requests
# (no token, insecure TLS) - should always fail on a hardened cluster
# (anonymous-auth=false, or RBAC denying system:anonymous everything).
# Usage: check-anonymous-api-access.sh https://<api-server>:6443
set -uo pipefail
api="$1"

code=$(curl -sk -o /tmp/k8s-anon-response.json -w '%{http_code}' "${api}/api/v1/namespaces")
echo "HTTP $code for GET ${api}/api/v1/namespaces (no auth)"

if [ "$code" = "200" ]; then
  echo "ANONYMOUS ACCESS WORKS - response saved to /tmp/k8s-anon-response.json"
else
  echo "Anonymous access denied as expected (or endpoint unreachable)."
fi
