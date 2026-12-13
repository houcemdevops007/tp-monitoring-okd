#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -uo pipefail   # pas de -e : une ressource déjà existante ne doit pas tout arrêter
NB=${NB:-20}                # nombre de candidats
PREFIXE=${PREFIXE:-candidat} # projets candidat01..candidatNN
# Supprimer uniquement les dashboards des candidats (jamais par label :
# les dashboards intégrés à OKD portent les mêmes labels)
for i in $(seq -w 1 $NB); do
  oc -n openshift-config-managed delete configmap dashboard-${PREFIXE}$i --ignore-not-found
  oc -n openshift-config-managed delete rolebinding,role dashboard-${PREFIXE}$i --ignore-not-found
done
oc -n openshift-config-managed delete rolebinding,role dashboard-create
