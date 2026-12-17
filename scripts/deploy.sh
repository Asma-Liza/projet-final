#!/usr/bin/env bash
# Arrêter le script dès qu'une commande échoue
set -e
# Se placer à la racine du dépôt, quel que soit le dossier de lancement
cd "$(dirname "$0")/.."
# Récupérer la dernière version de la branche main
git pull origin main
# Construire l'image Docker du site
docker build -t projet-final .
