#!/usr/bin/env bash
# Utiliser le nom du conteneur donné en argument, ou "site" par défaut
CONTAINER="${1:-site}"
# Vérifier que le conteneur existe, sinon afficher une erreur et s'arrêter
if ! docker inspect "$CONTAINER" >/dev/null 2>&1; then
  echo "Erreur : le conteneur $CONTAINER n'existe pas"
  exit 1
fi
# Récupérer les journaux du conteneur, en gardant uniquement les requêtes HTTP
LOGS=$(docker logs "$CONTAINER" 2>&1 | grep -E '"(GET|POST|PUT|DELETE|HEAD|PATCH) ' || true)
# Compter le nombre total de requêtes et le nombre d'erreurs 404
TOTAL=$(printf '%s\n' "$LOGS" | grep -c . || true)
ERRORS=$(printf '%s\n' "$LOGS" | grep -Ec ' 404 ' || true)
# Si aucune visite n'est enregistrée, l'afficher et s'arrêter proprement
if [ "$TOTAL" -eq 0 ]; then
  echo "Aucune visite enregistrée pour le conteneur $CONTAINER"
  exit 0
fi
