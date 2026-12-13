#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -euo pipefail
# Usage : ./scripts/appliquer.sh manifests/fichier.yaml [autre.yaml ...]
# Remplace ${NS} (et ${GIT_URL} s'il est défini) puis applique avec oc.
: "${NS:?Définissez NS avant : export NS=$(oc project -q)}"
for f in "$@"; do
  echo "→ $f"
  contenu=$(sed -e "s|\${NS}|${NS}|g" -e "s|\${GIT_URL}|${GIT_URL:-}|g" "$f")
  if grep -qE '^  namespace:' "$f"; then
    printf '%s\n' "$contenu" | oc apply -f -            # le fichier fixe déjà son namespace
  else
    printf '%s\n' "$contenu" | oc apply -n "$NS" -f -
  fi
done
