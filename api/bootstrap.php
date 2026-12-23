<?php
    use App\Common\DatabaseConnector;

    /**
     * Bootstrap da API Senhor Bolo
     * 
     * Estratégia de carregamento de variáveis de ambiente (por prioridade):
     *   1. Variáveis de ambiente do sistema (Render, Vercel, etc.) — já disponíveis
     *   2. Arquivo .env na raiz do projeto (desenvolvimento local)
     * 
     * Não requer phpdotenv instalado em produção (Render injeta as vars diretamente).
     */

    // Carrega .env local se existir (desenvolvimento) e as vars ainda não estiverem setadas
    if (empty($_ENV['DB_HOST']) && empty(getenv('DB_HOST'))) {
        $envFile = __DIR__ . '/.env';
        if (!file_exists($envFile)) {
            $envFile = __DIR__ . '/../.env';
        }
        if (file_exists($envFile)) {
            $lines = file($envFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
            foreach ($lines as $line) {
                if (strpos(trim($line), '#') === 0 || strpos($line, '=') === false) continue;
                list($key, $value) = explode('=', $line, 2);
                $key = trim($key);
                $value = trim($value);
                if (!isset($_ENV[$key])) {
                    $_ENV[$key] = $value;
                    putenv("$key=$value");
                }
            }
        }
    }

    // Normaliza: getenv() → $_ENV para compatibilidade (Render usa getenv)
    foreach (['DB_DRIVE','DB_HOST','DB_PORT','DB_NAME','DB_USER','DB_PASS','JWT_SECRET'] as $k) {
        if (empty($_ENV[$k]) && !empty(getenv($k))) {
            $_ENV[$k] = getenv($k);
        }
    }
?>
