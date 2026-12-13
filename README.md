# TP OKD – Créer un dashboard de supervision pour une application

TP progressif : chaque candidat déploie dans **son propre projet OKD** une application « boutique » instrumentée, collecte ses métriques avec Prometheus, puis construit un dashboard dans la console OKD et dans Grafana. Les alertes sont en bonus.

**Énoncé complet :** ouvrir [`index.html`](index.html) dans un navigateur, ou la version publiée sur GitHub Pages si elle est activée (Settings → Pages → branche `main`, dossier `/`).

## Contenu du dépôt

| Chemin | Rôle |
| --- | --- |
| `index.html` | Énoncé complet du TP (site d'une page, autonome) |
| `boutique/app.py` | Application Flask qui expose ses métriques sur `/metrics` |
| `boutique/requirements.txt` | Dépendances Python |
| `boutique/Dockerfile` | Image UBI 9 Python 3.11, compatible avec la SCC `restricted` |

## Déroulé

| Étape | Contenu | Qui | Durée |
| --- | --- | --- | --- |
| 0 | Activer le monitoring utilisateur, donner les droits | Formateur | 20 min |
| 1 | Écrire l'application instrumentée | Candidat | 30 min |
| 2 | Construire et déployer sur OKD | Candidat | 20 min |
| 3 | Déclarer la collecte (ServiceMonitor) | Candidat | 15 min |
| 4 | Générer du trafic | Candidat | 10 min |
| 5 | Explorer les métriques en PromQL | Candidat | 40 min |
| 6 | Dashboard dans la console OKD | Candidat | 45 min |
| 7 | Dashboard Grafana dans son projet (Grafana Operator) | Candidat | 45 min |
| 8 | Bonus : alertes (PrometheusRule) | Candidat | 30 min |

## Démarrage rapide (candidat)

```bash
git clone https://github.com/houcemdevops007/tp-monitoring-okd.git
cd tp-monitoring-okd/boutique

oc login https://api.<votre-cluster>:6443 -u candidat01
export NS=$(oc project -q)

oc new-build --name boutique --strategy docker --binary -n $NS
oc start-build boutique --from-dir=. --follow -n $NS
```

Suivre ensuite l'énoncé à partir de l'étape 2.2.

## Prérequis

- OKD 4.x avec le monitoring des workloads utilisateurs activé (étape 0)
- Rôle `monitoring-edit` pour chaque candidat dans son projet
- Grafana Operator installé depuis OperatorHub (étape 7)

---

Khlifi Houcem / Lead DevSecOps & Cloud
