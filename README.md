# Docker Lab

Environnement Docker prêt à l'emploi dans GitHub Codespaces, pour les TP et formations.

Contenu : Docker Engine, Docker Compose v2, Buildx, hadolint, dive, trivy.

## Démarrer

1. Cliquer sur **Use this template** puis **Open in a codespace** (machine 2 cœurs).
2. Attendre la fin de l'installation (1 à 2 minutes la première fois).
3. Vérifier :

```bash
docker version
docker compose version
docker run --rm hello-world
```

## Ouvrir une application dans le navigateur

```bash
docker run -d -p 8080:80 nginx
```

Le port 8080 apparaît dans l'onglet **Ports** de VS Code. Cliquer sur l'icône du globe pour l'ouvrir.

## Outils

| Commande | Rôle |
|---|---|
| `hadolint Dockerfile` | Vérifier les bonnes pratiques d'un Dockerfile |
| `dive mon-image` | Explorer les couches d'une image et leur taille |
| `trivy image mon-image` | Scanner les vulnérabilités d'une image |
| `docker buildx build` | Build multi-plateforme |

Registry locale pour les TP de push :

```bash
docker run -d -p 5000:5000 --name registry registry:2
docker tag mon-image localhost:5000/mon-image
docker push localhost:5000/mon-image
```

## Raccourcis

* `d` = `docker`, `dc` = `docker compose`, avec autocomplétion

## Quota et espace disque

Votre compte GitHub gratuit donne 120 heures-cœur par mois, soit 60 h sur une machine 2 cœurs.
Arrêtez le codespace à la fin de chaque séance et supprimez ceux que vous n'utilisez plus.

Les images prennent de la place : faites `docker system prune -a` de temps en temps.
