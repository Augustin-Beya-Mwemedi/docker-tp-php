New-Item -ItemType Directory -Force -Path .\docs | Out-Null

Set-Content -Path .\docs\procedure-deploiement.md -Encoding utf8 -Value @'

# Procédure de déploiement et de rollback — docker-tp-php

## Prérequis

- Docker Desktop actif sous Windows (PowerShell)
- Accès au dépôt Docker Hub `beya27/mon-app-php` (tags `1.0.0` et `1.1.0`)
- Dépôt local cloné dans `C:\docker-tp-php` (sans `.env` ni `secrets/` versionnés)

## 1. Déploiement d'une version (ex. `1.1.0`)

```powershell
$env:APP_VERSION = "1.1.0"
docker compose config
docker compose pull
docker compose up -d --force-recreate
docker compose ps
```
