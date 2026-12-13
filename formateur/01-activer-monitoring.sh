#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -euo pipefail
# Étape 0.1 – Active le monitoring des workloads utilisateurs (sans écraser une config existante)
if oc -n openshift-monitoring get configmap cluster-monitoring-config >/dev/null 2>&1; then
  echo "La ConfigMap cluster-monitoring-config existe déjà."
  echo "Ajoutez seulement « enableUserWorkload: true » dans config.yaml :"
  echo "  oc -n openshift-monitoring edit configmap cluster-monitoring-config"
  exit 1
fi
cat <<'EOF' | oc apply -f -
apiVersion: v1
kind: ConfigMap
metadata:
  name: cluster-monitoring-config
  namespace: openshift-monitoring
data:
  config.yaml: |
    enableUserWorkload: true
EOF
# Rétention réduite pour le lab (facultatif)
cat <<'EOF' | oc apply -f -
apiVersion: v1
kind: ConfigMap
metadata:
  name: user-workload-monitoring-config
  namespace: openshift-user-workload-monitoring
data:
  config.yaml: |
    prometheus:
      retention: 48h
EOF
echo "Attendez 1 à 3 minutes, puis : oc -n openshift-user-workload-monitoring get pods"
