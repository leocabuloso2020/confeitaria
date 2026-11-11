@echo off
chcp 65001 >nul
title Senhor Bolo - Desenvolvimento Local
color 0A

echo.
echo  🎂 SENHOR BOLO — Desenvolvimento Local
echo  ========================================
echo  Banco: Supabase (nuvem) | API + Web: local
echo.

set ROOT=%~dp0

:: Verificar PHP
where php >nul 2>&1
if %errorlevel% neq 0 (
    echo  ❌ PHP não encontrado. Instale via Laragon: https://laragon.org
    pause & exit /b 1
)

:: API REST PHP — porta 8000
echo  [1/2] Iniciando API REST em http://localhost:8000 ...
start "Senhor Bolo API (8000)" cmd /k "cd /d "%ROOT%api" && php -S localhost:8000 -t public_html"

:: Web PHP — porta 8080
echo  [2/2] Iniciando Web em http://localhost:8080 ...
start "Senhor Bolo Web (8080)" cmd /k "cd /d "%ROOT%web\Site" && php -S localhost:8080"

echo.
echo  ✅ Serviços iniciados!
echo.
echo  🔗 API : http://localhost:8000/api/bolo
echo  🌐 Web : http://localhost:8080
echo  🗄️  BD  : Supabase (ver .env.example para configurar)
echo.
echo  Para parar: feche as janelas abertas.
pause >nul
