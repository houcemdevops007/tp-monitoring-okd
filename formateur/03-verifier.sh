#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -uo pipefail   # pas de -e : une ressource déjà existante ne doit pas tout arrêter
PREFIXE_PROJET=${PREFIXE_PROJET:-tp-etudiant}   # projets tp-etudiant01, tp-etudiant02…
# L'utilisateur d'un projet est le nom du projet sans « tp- » (tp-etudiant01 -> etudiant01)
PROJETS=$(oc get projects -o name | sed "s|.*/||" | grep "^${PREFIXE_PROJET}")
[ -n "$PROJETS" ] || { echo "Aucun projet ${PREFIXE_PROJET}* trouvé"; exit 1; }
echo "Projets candidats : $(echo $PROJETS | wc -w)"
# Étape 0.5 – Vérifications avant la séance
oc -n openshift-user-workload-monitoring get pods
oc get crd | grep grafana.integreatly.org || echo "!! Grafana Operator absent : ./formateur/installer-operateur.sh grafana-operator"
for P in $PROJETS; do
  printf '%s : ' "$P"
  oc auth can-i create servicemonitors.monitoring.coreos.com -n $P --as ${P#tp-}
done
