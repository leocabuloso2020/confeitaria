<?php
// Roteador unico para Vercel Hobby (evita limite de 12 Serverless Functions)
$uri = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH);
$uri = ltrim($uri, '/');

if ($uri === '' || $uri === 'index.php') {
    chdir(__DIR__);
    require __DIR__ . '/index.php';
    exit;
}

$target = realpath(__DIR__ . '/' . $uri);
$base   = realpath(__DIR__);

// Se for um arquivo PHP dentro de web/Site
if ($target && str_starts_with($target, $base) && is_file($target) && pathinfo($target, PATHINFO_EXTENSION) === 'php') {
    chdir(dirname($target));
    require $target;
    exit;
}

// Se for pasta com index.php
if ($target && str_starts_with($target, $base) && is_dir($target) && is_file($target . '/index.php')) {
    chdir($target);
    require $target . '/index.php';
    exit;
}

// Fallback para home
chdir(__DIR__);
require __DIR__ . '/index.php';
