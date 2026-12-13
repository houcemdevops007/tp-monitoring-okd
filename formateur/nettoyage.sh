#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -uo pipefail   # pas de -e : une ressource déjà existante ne doit pas tout arrêter
PREFIXE_PROJET=${PREFIXE_PROJET:-tp-etudiant}   # projets tp-etudiant01, tp-etudiant02…
# L'utilisateur d'un projet est le nom du projet sans « tp- » (tp-etudiant01 -> etudiant01)
PROJETS=$(oc get projects -o name | sed "s|.*/||" | grep "^${PREFIXE_PROJET}")
[ -n "$PROJETS" ] || { echo "Aucun projet ${PREFIXE_PROJET}* trouvé"; exit 1; }
echo "Projets candidats : $(echo $PROJETS | wc -w)"
# Supprimer uniquement les dashboards des candidats (jamais par label :
# les dashboards intégrés à OKD portent les mêmes labels)
for P in $PROJETS; do
  oc -n openshift-config-managed delete configmap dashboard-$P --ignore-not-found
  oc -n openshift-config-managed delete rolebinding,role dashboard-$P --ignore-not-found
done
oc -n openshift-config-managed delete rolebinding,role dashboard-create
