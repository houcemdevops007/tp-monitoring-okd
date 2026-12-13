#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -euo pipefail
: "${NS:?Définissez NS avant : export NS=$(oc project -q)}"
# Étape 7 – compte de service lecteur + instance Grafana + source + dashboard
oc get sa grafana-lecteur -n "$NS" >/dev/null 2>&1 || oc create serviceaccount grafana-lecteur -n "$NS"
oc adm policy add-role-to-user view -z grafana-lecteur -n "$NS"
cd "$(dirname "$0")/.."
./scripts/appliquer.sh manifests/07a-grafana-token.yaml manifests/07b-grafana-instance.yaml \
  manifests/07c-grafana-datasource.yaml manifests/07d-grafana-dashboard.yaml
oc get route -n "$NS" | grep grafana || true
