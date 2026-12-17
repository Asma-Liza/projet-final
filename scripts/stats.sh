#!/usr/bin/env bash
# Utiliser le nom du conteneur donné en argument, ou "site" par défaut
CONTAINER="${1:-site}"
# Vérifier que le conteneur existe, sinon afficher une erreur et s'arrêter
if ! docker inspect "$CONTAINER" >/dev/null 2>&1; then
  echo "Erreur : le conteneur $CONTAINER n'existe pas"
  exit 1
fi
