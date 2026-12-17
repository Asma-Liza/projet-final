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
# Trouver l'adresse IP qui a fait le plus de requêtes
TOP_IP=$(printf '%s\n' "$LOGS" | awk '{print $1}' | sort | uniq -c | sort -nr | head -n 1 | awk '{print $2 " (" $1 " requêtes)"}')
# Trouver la page la plus demandée
TOP_PAGE=$(printf '%s\n' "$LOGS" | awk -F'"' '{split($2, parts, " "); print parts[2]}' | sort | uniq -c | sort -nr | head -n 1 | awk '{print $2 " (" $1 " requêtes)"}')
# Afficher les quatre indicateurs
echo "Statistiques du conteneur $CONTAINER"
echo "Requêtes totales : $TOTAL"
echo "Erreurs 404 : $ERRORS"
echo "IP la plus active : $TOP_IP"
echo "Page la plus demandée : $TOP_PAGE"
