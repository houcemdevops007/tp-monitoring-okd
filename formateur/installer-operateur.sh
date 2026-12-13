#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -euo pipefail
# Usage : ./formateur/installer-operateur.sh <paquet>   (ex. argocd-operator, grafana-operator)
# Installe un opérateur du catalogue en mode « All namespaces », sans passer par la console.
PKG=${1:?Nom du paquet attendu (voir : oc get packagemanifests -n openshift-marketplace)}
SRC=$(oc get packagemanifest "$PKG" -n openshift-marketplace -o jsonpath='{.status.catalogSource}')
CH=$(oc get packagemanifest "$PKG" -n openshift-marketplace -o jsonpath='{.status.defaultChannel}')
echo "Paquet $PKG — catalogue $SRC — canal $CH"
cat <<EOF | oc apply -f -
apiVersion: operators.coreos.com/v1alpha1
kind: Subscription
metadata:
  name: ${PKG}
  namespace: openshift-operators
spec:
  name: ${PKG}
  channel: ${CH}
  source: ${SRC}
  sourceNamespace: openshift-marketplace
EOF
echo "Attente de l'état Succeeded (Ctrl+C pour arrêter de suivre)…"
oc get csv -n openshift-operators -w
