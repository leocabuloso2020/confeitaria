<?php

/**
 * Sql - Classe de acesso ao banco de dados (PostgreSQL via Supabase)
 * 
 * Conexão via variáveis de ambiente injetadas pelo Render/Vercel.
 * Em desenvolvimento local, lidas do arquivo .env.
 * 
 * Conexão Supabase usa SSL obrigatório (sslmode=require).
 */
class Sql extends PDO {

    private $conn;

    public function __construct() {
        // Render injeta via getenv(); dev local usa $_ENV do bootstrap
        $host = getenv('DB_HOST') ?: ($_ENV['DB_HOST'] ?? 'localhost');
        $port = getenv('DB_PORT') ?: ($_ENV['DB_PORT'] ?? '5432');
        $db   = getenv('DB_NAME') ?: ($_ENV['DB_NAME'] ?? 'postgres');
        $user = getenv('DB_USER') ?: ($_ENV['DB_USER'] ?? 'senhor_bolo_user');
        $pass = getenv('DB_PASS') ?: ($_ENV['DB_PASS'] ?? 'senha_segura_123');

        // sslmode=require para Supabase; em localhost é ignorado graciosamente
        $dsn = "pgsql:host={$host};port={$port};dbname={$db};sslmode=require";

        $this->conn = new PDO($dsn, $user, $pass, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        ]);
    }

    private function setParameters($statement, $parameters = []) {
        foreach ($parameters as $key => $value) {
            $statement->bindValue($key, $value);
        }
    }

    public function queryTeste($rawQuery, $params = []) {
        $stmt = $this->conn->prepare($rawQuery);
        $this->setParameters($stmt, $params);
        $stmt->execute();
        return $stmt;
    }

    public function select($rawQuery, $params = []) {
        $stmt = $this->queryTeste($rawQuery, $params);
        $this->conn = null;
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

}
?>
