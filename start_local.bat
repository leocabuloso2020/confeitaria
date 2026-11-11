@echo off
chcp 65001 >nul
title Confeitaria - Desenvolvimento Local
color 0A

echo.
echo  🎂 CONFEITARIA — Desenvolvimento Local
echo  ========================================
echo  Banco: Supabase (nuvem) ^| API + Web: local
echo.

set ROOT=%~dp0
set "PHP_WINGET=C:\Users\User\AppData\Local\Microsoft\WinGet\Packages\PHP.PHP.8.3_Microsoft.Winget.Source_8wekyb3d8bbwe"

:: Verificar se php está no PATH ou usar caminho direto
where php >nul 2>&1
if %errorlevel% equ 0 (
    set "PHP_CMD=php"
) else (
    if exist "%PHP_WINGET%\php.exe" (
        set "PHP_CMD=%PHP_WINGET%\php.exe"
        set "PATH=%PATH%;%PHP_WINGET%"
    ) else (
        echo  ❌ PHP não encontrado.
        pause & exit /b 1
    )
)

:: API REST PHP — porta 8000
echo  [1/2] Iniciando API REST em http://localhost:8000 ...
start "Confeitaria API (8000)" cmd /k "cd /d "%ROOT%api" && "%PHP_CMD%" -S localhost:8000 -t public_html"

:: Web PHP — porta 8080
echo  [2/2] Iniciando Web em http://localhost:8080 ...
start "Confeitaria Web (8080)" cmd /k "cd /d "%ROOT%web\Site" && "%PHP_CMD%" -S localhost:8080"

echo.
echo  ✅ Serviços iniciados!
echo.
echo  🔗 API : http://localhost:8000/api/bolo
echo  🌐 Web : http://localhost:8080
echo  🗄️  BD  : Supabase (ver .env.example para configurar)
echo.
echo  Para parar: feche as janelas abertas no terminal.
pause >nul
