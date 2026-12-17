# Projet final — Asmaa et Liza
Projet final Linux, GitHub et Docker — équipe Asmaa et Liza

## Présentation

Ce projet déploie un site web statique avec GitHub, Linux (Ubuntu sous WSL2) et Docker.
Le site se trouve dans le dossier `site/` et il est servi par un conteneur basé sur l'image `php:8.4-apache`.
En local, le site est accessible à l'adresse `http://asmaa-liza.test:8081`.

Le travail a été réalisé en équipe avec le circuit GitHub complet pour chaque tâche :
issue attribuée, branche dédiée, au moins trois commits, pull request relue par l'autre membre
avec une demande de modification, correction, approbation, puis fusion en Squash and merge.

## Installation sur un serveur neuf

Prérequis : Ubuntu (ou WSL2 sous Windows) avec Git, Docker et curl installés.

1. Cloner le dépôt dans le dossier du serveur :

       mkdir -p ~/serveur
       cd ~/serveur
       git clone https://github.com/Asma-Liza/projet-final.git
       cd projet-final

2. Ajouter le domaine local dans le fichier `/etc/hosts` :

       echo "127.0.0.1 asmaa-liza.test" | sudo tee -a /etc/hosts

3. Déployer le site :

       ./scripts/deploy.sh

   Le script doit afficher `Déploiement réussi`.
   Au premier déploiement, Docker télécharge l'image `php:8.4-apache`, ce qui peut prendre quelques minutes.

4. Vérifier que le site répond :

       curl http://asmaa-liza.test:8081

   On peut aussi ouvrir `http://asmaa-liza.test:8081` dans un navigateur.

5. Afficher les statistiques du conteneur :

       ./scripts/stats.sh

## Rôle des scripts

### `scripts/deploy.sh`

Script de déploiement, commenté commande par commande et exécutable dès le clone.
Il récupère la dernière version de la branche `main`, reconstruit l'image Docker,
supprime l'ancien conteneur `site`, lance le nouveau conteneur sur le port 8081
de la machine vers le port 80 du conteneur, puis vérifie avec `curl` que le site répond.
Il affiche `Déploiement réussi` si tout fonctionne, sinon un message d'échec
sur la sortie d'erreur et un code de sortie `exit 1`.

### `scripts/stats.sh`

Script de statistiques, commenté commande par commande et exécutable dès le clone.
Il lit les journaux du conteneur `site` et affiche quatre indicateurs :
le nombre de requêtes totales, le nombre d'erreurs 404, l'adresse IP la plus active
et la page la plus demandée, en utilisant des pipes.
Si le conteneur n'existe pas ou s'il n'a reçu aucune visite, il affiche un message clair
et se termine avec `exit 1`.

## Répartition du travail

- Asmaa : le site (`site/index.html` et `site/style.css`), le script de déploiement
  `scripts/deploy.sh` et la première version de ce README.
- Liza : la configuration GitHub, le `Dockerfile`, le `.dockerignore`,
  le script de statistiques `scripts/stats.sh` et la complétion de ce README avec les captures.
- Chacune a relu le travail de l'autre sur GitHub avant chaque fusion.

## Captures

### Déploiement réussi

![Déploiement réussi](captures/deploy.png)

### Statistiques du conteneur

![Statistiques du conteneur](captures/stats.png)

### Site via curl

![Site via curl](captures/curl.png)
