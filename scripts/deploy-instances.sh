#!/bin/bash
set -euo pipefail

NAMESPACE="${NAMESPACE:-mpstat}"
COUNT="${COUNT:-196}"
BASE_NAME="${BASE_NAME:-tor}"
CHART_DIR="${CHART_DIR:-./chart}"
EXTRA_FLAGS="${EXTRA_FLAGS:---set tor.socks5Proxy=xray-proxy:1080}"

echo "Deploying $COUNT tor-proxy instances in namespace $NAMESPACE"
echo "  chart: $CHART_DIR"
echo "  flags: $EXTRA_FLAGS"
echo ""

for i in $(seq 0 $((COUNT - 1))); do
  NAME="${BASE_NAME}${i}-proxy"
  printf "[%3d/%d] %-20s " $((i + 1)) $COUNT "$NAME"
  if helm upgrade --install "$NAME" "$CHART_DIR" -n "$NAMESPACE" $EXTRA_FLAGS \
    --set-string podAnnotations.tor-id="${i}" >/dev/null 2>&1; then
    echo "OK"
  else
    echo "FAILED"
    exit 1
  fi
done

echo ""
echo "Done: $COUNT instances deployed in namespace $NAMESPACE"
echo "List: kubectl -n $NAMESPACE get pods,svc | grep tor"
