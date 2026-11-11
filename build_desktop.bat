@echo off
chcp 65001 >nul
title Confeitaria - Compilando Desktop C#
color 0A

echo.
echo  🖥️  Compilando Confeitaria Desktop (C# .NET WinForms)...
echo  =======================================================
echo.

set MSBUILD="C:\Program Files (x86)\Microsoft Visual Studio\2019\BuildTools\MSBuild\Current\Bin\MSBuild.exe"
set SLN="%~dp0desktop\SrBolo_Prototype1\SrBolo_Prototype1.sln"
set REF_PATH="%~dp0desktop\SrBolo_Prototype1\packages\ReferenceAssemblies\v4.7.2"

%MSBUILD% %SLN% /t:Build /p:Configuration=Debug /p:FrameworkPathOverride=%REF_PATH% /nologo /verbosity:minimal

if %errorlevel% equ 0 (
    echo.
    echo  ✅ Compilação concluída com sucesso!
    echo  📁 Executável gerado em:
    echo     desktop\SrBolo_Prototype1\SrBolo_Prototype1\bin\Debug\SrBolo_Prototype1.exe
    echo.
) else (
    echo.
    echo  ❌ Erro durante a compilação.
    echo.
)

pause
