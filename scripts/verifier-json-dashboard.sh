#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -euo pipefail
# Vérifie que le JSON contenu dans un dashboard console est valide
f=${1:-manifests/06b-dashboard-console-complet.yaml}
sed -n '/^  boutique-/,$p' "$f" | tail -n +2 | sed 's/${NS}/candidat/g' | python3 -m json.tool > /dev/null && echo "JSON OK : $f"
