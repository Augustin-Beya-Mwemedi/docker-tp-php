# Retour d'expérience — Partie 7 (PHP / Apache / Docker)

La finalisation de la Partie 7 sur `C:\docker-tp-php` a permis de valider un cycle complet de packaging, publication, déploiement et rollback sur le registre `beya27/mon-app-php` avec les versions `1.0.0` et `1.1.0`.

Trois points clés ont structuré la démarche :

1. **Complétude du build** : l'endpoint `/info.php` renvoyait initialement `404` parce que le `Dockerfile` ne copiait que `index.php` et `health.php`. L'ajout explicite de `info.php` dans `COPY` et l'ajustement de `.dockerignore` ont corrigé le contenu de l'image.
2. **Cohérence Compose et registre** : la présence d'un bloc `build:` et d'une référence locale sans préfixe maintenait le service `web` (`tp-php-web-1`) sur une ancienne image. L'alignement sur `beya27/mon-app-php:${APP_VERSION:-1.1.0}` a rendu les déploiements reproductibles via `docker compose pull`.
3. **Authentification et droits du PAT** : des erreurs `insufficient_scope` et une saisie vide via `Read-Host -AsSecureString` ont temporairement bloqué la mise à jour des tags distants. Une reconnexion avec un jeton disposant des droits d'écriture a permis de publier `1.0.0` et `1.1.0`.

Les vérifications ont confirmé la santé du conteneur (`health.php` en `ok`), le déploiement de `1.1.0` (`adbc4e48e841`), puis le rollback vers `1.0.0` (`436ca921d4ec`), avec les preuves archivées dans `preuves/` avant le nettoyage local (`docker compose down`).
