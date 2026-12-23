<?php
// Roteador unico para Vercel Hobby (evita limite de 12 Serverless Functions)
$uri = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH);
$uri = rawurldecode(ltrim($uri, '/'));

$base   = realpath(__DIR__);
$target = $uri !== '' ? realpath(__DIR__ . '/' . $uri) : $base . '/index.php';

// Servir arquivos estaticos (CSS, imagens, fontes, JS)
if ($target && str_starts_with($target, $base) && is_file($target)) {
    $ext = strtolower(pathinfo($target, PATHINFO_EXTENSION));
    if ($ext !== 'php') {
        $mimes = [
            'css'   => 'text/css; charset=utf-8',
            'js'    => 'application/javascript; charset=utf-8',
            'png'   => 'image/png',
            'jpg'   => 'image/jpeg',
            'jpeg'  => 'image/jpeg',
            'gif'   => 'image/gif',
            'svg'   => 'image/svg+xml',
            'webp'  => 'image/webp',
            'ico'   => 'image/x-icon',
            'woff'  => 'font/woff',
            'woff2' => 'font/woff2',
            'ttf'   => 'font/ttf',
            'json'  => 'application/json',
            'map'   => 'application/json',
        ];
        if (isset($mimes[$ext])) {
            header('Content-Type: ' . $mimes[$ext]);
            header('Cache-Control: public, max-age=86400');
        }
        readfile($target);
        exit;
    }

    // Arquivo PHP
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
