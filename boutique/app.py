import random
import time

from flask import Flask, jsonify
from prometheus_client import Counter, Gauge, Histogram, make_wsgi_app
from werkzeug.middleware.dispatcher import DispatcherMiddleware

app = Flask(__name__)

# --- Métriques techniques ---
REQUETES = Counter(
    "boutique_http_requests_total",
    "Nombre de requêtes HTTP reçues",
    ["route", "code"],
)
LATENCE = Histogram(
    "boutique_http_request_duration_seconds",
    "Durée de traitement des requêtes HTTP",
    ["route"],
    buckets=(0.05, 0.1, 0.25, 0.5, 1, 2, 5),
)

# --- Métriques métier ---
COMMANDES = Counter("boutique_commandes_total", "Commandes validées", ["produit"])
PANIERS = Gauge("boutique_paniers_actifs", "Nombre de paniers ouverts (simulé)")

PRODUITS = ["clavier", "souris", "ecran", "casque"]


def mesurer(route, code, debut):
    REQUETES.labels(route=route, code=str(code)).inc()
    LATENCE.labels(route=route).observe(time.time() - debut)


@app.route("/")
def accueil():
    debut = time.time()
    mesurer("/", 200, debut)
    return jsonify(message="Bienvenue dans la boutique", produits=PRODUITS)


@app.route("/commande")
def commande():
    debut = time.time()
    time.sleep(random.uniform(0.05, 0.4))
    produit = random.choice(PRODUITS)
    COMMANDES.labels(produit=produit).inc()
    PANIERS.set(random.randint(0, 30))
    mesurer("/commande", 200, debut)
    return jsonify(statut="ok", produit=produit)


@app.route("/lent")
def lent():
    debut = time.time()
    time.sleep(random.uniform(1, 3))
    mesurer("/lent", 200, debut)
    return jsonify(statut="ok", detail="réponse lente")


@app.route("/erreur")
def erreur():
    debut = time.time()
    mesurer("/erreur", 500, debut)
    return jsonify(statut="erreur"), 500


@app.route("/sante")
def sante():
    return jsonify(statut="ok")


# /metrics est servi par prometheus_client
app.wsgi_app = DispatcherMiddleware(app.wsgi_app, {"/metrics": make_wsgi_app()})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
