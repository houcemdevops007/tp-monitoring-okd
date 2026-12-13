#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -euo pipefail
: "${NS:?Définissez NS avant : export NS=$(oc project -q)}"
# Étape 2 – build dans le cluster, déploiement, route
cd "$(dirname "$0")/../boutique"
oc get bc boutique -n "$NS" >/dev/null 2>&1 || oc new-build --name boutique --strategy docker --binary -n "$NS"
oc start-build boutique --from-dir=. --follow -n "$NS"
cd ..
./scripts/appliquer.sh manifests/02-deploiement-boutique.yaml
oc get route boutique -n "$NS" >/dev/null 2>&1 || oc expose service boutique -n "$NS"
echo "URL : http://$(oc get route boutique -n "$NS" -o jsonpath='{.spec.host}')"
