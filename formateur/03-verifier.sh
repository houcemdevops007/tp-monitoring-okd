#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -uo pipefail   # pas de -e : une ressource déjà existante ne doit pas tout arrêter
NB=${NB:-20}                # nombre de candidats
PREFIXE=${PREFIXE:-candidat} # projets candidat01..candidatNN
# Étape 0.5 – Vérifications avant la séance
oc -n openshift-user-workload-monitoring get pods
oc get crd | grep grafana.integreatly.org || echo "!! Grafana Operator absent : ./formateur/installer-operateur.sh grafana-operator"
for i in $(seq -w 1 $NB); do
  printf '%s : ' "${PREFIXE}$i"
  oc auth can-i create servicemonitors.monitoring.coreos.com -n ${PREFIXE}$i --as ${PREFIXE}$i
done
