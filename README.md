# TP OKD – Créer un dashboard de supervision pour une application

TP progressif : chaque candidat déploie dans **son propre projet OKD** une application « boutique » instrumentée, collecte ses métriques avec Prometheus, puis construit un dashboard dans la console OKD et dans Grafana. Les alertes sont en bonus.

**Énoncé complet :** ouvrir [`index.html`](index.html) dans un navigateur, ou la version publiée sur GitHub Pages si elle est activée (Settings → Pages → branche `main`, dossier `/`).

## Contenu du dépôt

```
├── index.html                 Énoncé complet (site d'une page, autonome)
├── boutique/                  Application Flask instrumentée (étape 1)
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
├── manifests/                 Un fichier par étape, ${NS} remplacé à l'application
│   ├── 02-deploiement-boutique.yaml        Deployment + Service (port nommé « web »)
│   ├── 03-servicemonitor.yaml
│   ├── 04-generateur-trafic.yaml
│   ├── 06a-dashboard-console-simple.yaml   Dashboard console : 1 panneau
│   ├── 06b-dashboard-console-complet.yaml  Dashboard console : 5 lignes, 12 panneaux
│   ├── 07a-grafana-token.yaml              Jeton du compte de service lecteur
│   ├── 07b-grafana-instance.yaml
│   ├── 07c-grafana-datasource.yaml         Thanos Querier, port 9092 (tenancy)
│   ├── 07d-grafana-dashboard.yaml
│   └── 08-alertes.yaml                     PrometheusRule (bonus)
├── scripts/                   Côté candidat
│   ├── appliquer.sh                 Applique un manifeste en remplaçant ${NS}
│   ├── 02-build-et-deploiement.sh   Build dans le cluster + déploiement + route
│   ├── 07-grafana.sh                Toute l'étape 7 d'un coup
│   ├── charge.sh                    Fait varier le générateur de trafic
│   ├── verifier-json-dashboard.sh   Valide le JSON d'un dashboard console
│   └── nettoyage.sh
└── formateur/                 Côté formateur (cluster-admin)
    ├── 01-activer-monitoring.sh     Monitoring des workloads utilisateurs
    ├── 02-droits-candidats.sh       monitoring-edit + droits limités sur les dashboards
    ├── installer-operateur.sh       Installe un opérateur du catalogue (ex. grafana-operator)
    ├── 03-verifier.sh
    └── nettoyage.sh
```

## Démarrage rapide

**Formateur** (une fois, avant la séance) :

```bash
# Les projets tp-etudiant* sont trouvés automatiquement (autre préfixe : export PREFIXE_PROJET=...)
./formateur/01-activer-monitoring.sh
./formateur/02-droits-candidats.sh
./formateur/installer-operateur.sh grafana-operator
./formateur/03-verifier.sh
```

**Candidat** :

```bash
git clone https://github.com/houcemdevops007/tp-monitoring-okd.git && cd tp-monitoring-okd
oc login https://api.<votre-cluster>:6443 -u etudiant01
oc project tp-etudiant01
export NS=$(oc project -q)

./scripts/02-build-et-deploiement.sh                         # étape 2
./scripts/appliquer.sh manifests/03-servicemonitor.yaml        # étape 3
./scripts/appliquer.sh manifests/04-generateur-trafic.yaml     # étape 4
./scripts/appliquer.sh manifests/06b-dashboard-console-complet.yaml   # étape 6
./scripts/07-grafana.sh                                      # étape 7
./scripts/appliquer.sh manifests/08-alertes.yaml               # étape 8 (bonus)
```

Les scripts font gagner du temps, mais l'énoncé reste la référence. Il explique chaque fichier et pose les questions de l'étape.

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

---

Khlifi Houcem / Lead DevSecOps & Cloud
