#!/usr/bin/env bash
# TP OKD – Khlifi Houcem / Lead DevSecOps & Cloud
set -euo pipefail
: "${NS:?Définissez NS avant : export NS=$(oc project -q)}"
oc delete grafanadashboard,grafanadatasource,grafana --all -n $NS
oc delete prometheusrule boutique-alertes -n $NS
oc delete servicemonitor boutique -n $NS
oc delete deployment boutique generateur-trafic -n $NS
oc delete service,route boutique -n $NS
oc delete buildconfig,imagestream boutique -n $NS
oc delete secret grafana-lecteur-token -n $NS
oc delete serviceaccount grafana-lecteur -n $NS
oc delete configmap dashboard-$NS -n openshift-config-managed
