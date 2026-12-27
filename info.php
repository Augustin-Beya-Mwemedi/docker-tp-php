<?php
header('Content-Type: application/json; charset=utf-8');

$version = getenv('APP_VERSION') ?: 'unknown';
$envName = getenv('APP_ENV') ?: 'production';

echo json_encode([
    'service' => 'docker-tp-php',
    'version' => $version,
    'environment' => $envName,
    'hostname' => gethostname(),
    'php_version' => PHP_VERSION,
    'server_time_utc' => gmdate('c'),
], JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES);