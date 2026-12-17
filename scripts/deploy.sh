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
