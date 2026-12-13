#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -uo pipefail   # pas de -e : une ressource déjà existante ne doit pas tout arrêter
NB=${NB:-20}                # nombre de candidats
PREFIXE=${PREFIXE:-candidat} # projets candidat01..candidatNN
# Étapes 0.2 et 0.3 – monitoring-edit + droits limités sur les dashboards console
for i in $(seq -w 1 $NB); do
  oc adm policy add-role-to-user monitoring-edit ${PREFIXE}$i -n ${PREFIXE}$i
done

# Groupe des candidats
oc adm groups new candidats $(for i in $(seq -w 1 $NB); do echo -n "${PREFIXE}$i "; done)

# Création autorisée pour le groupe (création seulement : impossible d'écraser une ConfigMap existante)
oc -n openshift-config-managed create role dashboard-create \
  --verb=create --resource=configmaps
oc -n openshift-config-managed create rolebinding dashboard-create \
  --role=dashboard-create --group=candidats

# Lecture/modification/suppression limitées à sa propre ConfigMap pour chaque candidat
for i in $(seq -w 1 $NB); do
  oc -n openshift-config-managed create role dashboard-${PREFIXE}$i \
    --verb=get,update,patch,delete --resource=configmaps \
    --resource-name=dashboard-${PREFIXE}$i
  oc -n openshift-config-managed create rolebinding dashboard-${PREFIXE}$i \
    --role=dashboard-${PREFIXE}$i --user=${PREFIXE}$i
done
