# docker-tp-php

Déploiement et validation d'une application PHP / Apache conteneurisée avec Docker et Docker Compose (Partie 7).

## Structure du dépôt
- `index.php`, `health.php`, `info.php` : points d'entrée de l'application
- `Dockerfile`, `.dockerignore`, `compose.yaml`, `.env.example` : build et orchestration
- `docs/procedure-deploiement.md` : procédure de déploiement et de rollback
- `docs/retour-experience.md` : retour d'expérience de la Partie 7
- `preuves/` : captures de validation (`01-docker-windows.png` à `05-rollback.png`)

## Registre Docker Hub
- Dépôt : `beya27/mon-app-php`
- Tags validés : `1.0.0` (rollback) et `1.1.0` (avec `info.php`)

## Démarrage rapide
```powershell
$env:APP_VERSION = "1.1.0"
docker compose pull
docker compose up -d --force-recreate
Invoke-RestMethod [http://127.0.0.1:8080/health.php](http://127.0.0.1:8080/health.php)
Invoke-RestMethod [http://127.0.0.1:8080/info.php](http://127.0.0.1:8080/info.php)
```

Voir [la procédure de déploiement](docs/procedure-deploiement.md) et [le retour d'expérience](docs/retour-experience.md).