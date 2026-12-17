#!/usr/bin/env bash
# Arrêter le script dès qu'une commande échoue
set -e
# Se placer à la racine du dépôt, quel que soit le dossier de lancement
cd "$(dirname "$0")/.."
# Récupérer la dernière version de la branche main
git pull origin main
# Construire l'image Docker du site
docker build -t projet-final .
# Supprimer l'ancien conteneur s'il existe, sans erreur s'il n'existe pas
docker rm -f site >/dev/null 2>&1 || true
# Lancer le nouveau conteneur, port 8081 de la machine vers le port 80 du conteneur
docker run -d --name site -p 8081:80 projet-final
# Laisser à Apache le temps de démarrer
sleep 2
# Vérifier que le site répond, sinon afficher l'échec et sortir en erreur
if curl -fsS http://localhost:8081 >/dev/null; then
  # Afficher le message de réussite demandé
  echo "Déploiement réussi"
else
  # Afficher le message d'échec
  echo "Échec du déploiement : le site ne répond pas" >&2
  # Sortir avec un code d'erreur
  exit 1
fi
