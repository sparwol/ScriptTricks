# Kubernetes

Cluster-level enumeration once you have some kubeconfig/service-account
access (from a landed pod, a leaked token, or client-provided creds). See
`../Containers/` for the single-host Docker equivalent.

- `k8s-enum.sh` - `kubectl` sweep of namespaces, pods, secrets (names only),
  and what the current identity is actually allowed to do (`auth can-i --list`).
- `find-privileged-pods.sh` - flags pods running privileged, hostNetwork,
  hostPID, or with a hostPath mount to `/` - all are container-escape-adjacent.
- `dump-serviceaccount-token.sh` - from inside a pod, pulls the mounted
  service-account token/CA/namespace so you can reuse them against the API
  server from outside the pod.
- `check-anonymous-api-access.sh` - tests whether the API server answers
  unauthenticated requests (`--insecure-skip-tls-verify`, no token) - should
  always fail on a hardened cluster.
