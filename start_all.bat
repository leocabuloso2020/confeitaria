@echo off
chcp 65001 >nul
title Senhor Bolo - Iniciando Serviços
color 0A

echo.
echo  ██████╗ ███████╗███╗   ██╗██╗  ██╗ ██████╗ ██████╗      ██████╗  ██████╗ ██╗      ██████╗ 
echo  ██╔════╝██╔════╝████╗  ██║██║  ██║██╔═══██╗██╔══██╗     ██╔══██╗██╔═══██╗██║     ██╔═══██╗
echo  ███████╗█████╗  ██╔██╗ ██║███████║██║   ██║██████╔╝     ██████╔╝██║   ██║██║     ██║   ██║
echo  ╚════██║██╔══╝  ██║╚██╗██║██╔══██║██║   ██║██╔══██╗     ██╔══██╗██║   ██║██║     ██║   ██║
echo  ███████║███████╗██║ ╚████║██║  ██║╚██████╔╝██║  ██║     ██████╔╝╚██████╔╝███████╗╚██████╔╝
echo  ╚══════╝╚══════╝╚═╝  ╚═══╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝     ╚═════╝  ╚═════╝ ╚══════╝ ╚═════╝ 
echo.
echo  Sistema de Gestao de Confeitaria - CDPDevTeam
echo  ==============================================
echo.

set ROOT=%~dp0

:: ── 1. Banco de Dados (Docker) ──────────────────────────────
echo [1/4] Iniciando banco de dados PostgreSQL (Docker)...
where docker >nul 2>&1
if %errorlevel% neq 0 (
    echo  [AVISO] Docker nao encontrado. Instale o Docker Desktop:
    echo          https://www.docker.com/products/docker-desktop/
    echo          Ou suba um banco PostgreSQL manualmente na porta 5432.
) else (
    docker compose -f "%ROOT%docker-compose.yml" up -d
    echo  [OK] Banco de dados subindo em background...
    echo  [INFO] Aguarde ~15 segundos para o banco inicializar completamente.
    timeout /t 5 /nobreak >nul
)
echo.

:: ── 2. API REST PHP ──────────────────────────────────────────
echo [2/4] Iniciando API REST PHP em http://localhost:8000 ...
where php >nul 2>&1
if %errorlevel% neq 0 (
    echo  [AVISO] PHP nao encontrado no PATH.
    echo          Instale o PHP 8.x: https://windows.php.net/download/
    echo          Ou use o XAMPP: https://www.apachefriends.org/
    echo          Adicione o PHP ao PATH do sistema e reinicie este script.
) else (
    start "Senhor Bolo - API (porta 8000)" cmd /k "cd /d "%ROOT%api" && php -S localhost:8000 -t public_html"
    echo  [OK] API iniciada - Acesse: http://localhost:8000/api/bolo
)
echo.

:: ── 3. Frontend Web PHP ──────────────────────────────────────
echo [3/4] Iniciando Frontend Web PHP em http://localhost:8080 ...
where php >nul 2>&1
if %errorlevel% neq 0 (
    echo  [AVISO] PHP nao encontrado. Ver instrucoes acima.
) else (
    start "Senhor Bolo - Web (porta 8080)" cmd /k "cd /d "%ROOT%web\Site" && php -S localhost:8080"
    echo  [OK] Web iniciado - Acesse: http://localhost:8080
)
echo.

:: ── 4. Resumo e URLs ─────────────────────────────────────────
echo [4/4] Servicos configurados!
echo.
echo  ┌──────────────────────────────────────────────────────┐
echo  │  SENHOR BOLO - URLs dos Servicos                     │
echo  ├──────────────────────────────────────────────────────┤
echo  │  🗄️  Banco   : localhost:5432 (PostgreSQL/Docker)    │
echo  │  🔗 API     : http://localhost:8000/api/bolo         │
echo  │  🌐 Web     : http://localhost:8080                  │
echo  │  🖥️  Desktop : Abra desktop\SrBolo_Prototype1.sln    │
echo  │  📱 Mobile  : cd mobile\senhor_bolo && flutter run   │
echo  │  📊 pgAdmin : http://localhost:5050 (com --profile)  │
echo  └──────────────────────────────────────────────────────┘
echo.
echo  Pressione qualquer tecla para fechar esta janela...
pause >nul
