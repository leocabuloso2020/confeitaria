@echo off
chcp 65001 >nul
title Senhor Bolo - Desenvolvimento Local
color 0A

echo.
echo  ðŸŽ‚ SENHOR BOLO â€” Desenvolvimento Local
echo  ========================================
echo  Banco: Supabase (nuvem) | API + Web: local
echo.

set ROOT=%~dp0

:: Verificar PHP
where php >nul 2>&1
if %errorlevel% neq 0 (
    echo  âŒ PHP nÃ£o encontrado. Instale via Laragon: https://laragon.org
    pause & exit /b 1
)

:: API REST PHP â€” porta 8000
echo  [1/2] Iniciando API REST em http://localhost:8000 ...
start "Confeitaria API (8000)" cmd /k "cd /d "%ROOT%api" && php -S localhost:8000 -t public_html"

:: Web PHP â€” porta 8080
echo  [2/2] Iniciando Web em http://localhost:8080 ...
start "Confeitaria Web (8080)" cmd /k "cd /d "%ROOT%web\Site" && php -S localhost:8080"

echo.
echo  âœ… ServiÃ§os iniciados!
echo.
echo  ðŸ”— API : http://localhost:8000/api/bolo
echo  ðŸŒ Web : http://localhost:8080
echo  ðŸ—„ï¸  BD  : Supabase (ver .env.example para configurar)
echo.
echo  Para parar: feche as janelas abertas.
pause >nul

