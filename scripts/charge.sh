#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -euo pipefail
: "${NS:?Définissez NS avant : export NS=$(oc project -q)}"
# Fait varier la charge : ./scripts/charge.sh 3   (0 = arrêt du trafic)
oc scale deployment generateur-trafic --replicas="${1:-1}" -n "$NS"
