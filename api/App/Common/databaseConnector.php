<?php
    namespace App\Common;

    /**
     * DatabaseConnector — Conexão PDO com PostgreSQL (Supabase em produção)
     *
     * Render injeta as variáveis via getenv().
     * Dev local usa $_ENV carregado pelo bootstrap.php via .env.
     * 
     * sslmode=require é exigido pelo Supabase e ignorado em localhost.
     */
    class DatabaseConnector {
        public static function getConnection() {

            $drive = getenv('DB_DRIVE') ?: ($_ENV['DB_DRIVE'] ?? 'pgsql');
            $host  = getenv('DB_HOST')  ?: ($_ENV['DB_HOST']  ?? 'localhost');
            $port  = getenv('DB_PORT')  ?: ($_ENV['DB_PORT']  ?? '5432');
            $db    = getenv('DB_NAME')  ?: ($_ENV['DB_NAME']  ?? 'postgres');
            $user  = getenv('DB_USER')  ?: ($_ENV['DB_USER']  ?? 'senhor_bolo_user');
            $pass  = getenv('DB_PASS')  ?: ($_ENV['DB_PASS']  ?? 'senha_segura_123');

            try {
                return new \PDO(
                    "{$drive}:host={$host};port={$port};dbname={$db};sslmode=require",
                    $user,
                    $pass,
                    [\PDO::ATTR_ERRMODE => \PDO::ERRMODE_EXCEPTION]
                );
            } catch (\PDOException $e) {
                http_response_code(503);
                exit(json_encode(['error' => 'Database connection failed: ' . $e->getMessage()]));
            }
        }
    }
?>
