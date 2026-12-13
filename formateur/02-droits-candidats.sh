#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -uo pipefail   # pas de -e : une ressource déjà existante ne doit pas tout arrêter
PREFIXE_PROJET=${PREFIXE_PROJET:-tp-etudiant}   # projets tp-etudiant01, tp-etudiant02…
# L'utilisateur d'un projet est le nom du projet sans « tp- » (tp-etudiant01 -> etudiant01)
PROJETS=$(oc get projects -o name | sed "s|.*/||" | grep "^${PREFIXE_PROJET}")
[ -n "$PROJETS" ] || { echo "Aucun projet ${PREFIXE_PROJET}* trouvé"; exit 1; }
echo "Projets candidats : $(echo $PROJETS | wc -w)"
# Étapes 0.2 et 0.3 – monitoring-edit + droits limités sur les dashboards console

for P in $PROJETS; do
  U=${P#tp-}
  oc adm policy add-role-to-user monitoring-edit $U -n $P
done

# Groupe des candidats
oc adm groups new candidats $(for P in $PROJETS; do echo -n "${P#tp-} "; done)

# Création autorisée pour le groupe (création seulement : impossible d'écraser une ConfigMap existante)
oc -n openshift-config-managed create role dashboard-create \
  --verb=create --resource=configmaps
oc -n openshift-config-managed create rolebinding dashboard-create \
  --role=dashboard-create --group=candidats

# Lecture/modification/suppression limitées à sa propre ConfigMap pour chaque candidat
# (la ConfigMap d'un candidat s'appelle dashboard-<son projet>, ex. dashboard-tp-etudiant01)
for P in $PROJETS; do
  U=${P#tp-}
  oc -n openshift-config-managed create role dashboard-$P \
    --verb=get,update,patch,delete --resource=configmaps \
    --resource-name=dashboard-$P
  oc -n openshift-config-managed create rolebinding dashboard-$P \
    --role=dashboard-$P --user=$U
done
