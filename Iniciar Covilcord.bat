@echo off
chcp 65001 >nul
title O Covil - Covilcord
cd /d "%~dp0"

rem Dados do servidor (banco, certificados, uploads e .env) fora da pasta do app.
set "HAVEN_DATA_DIR=%APPDATA%\Covilcord"
if not exist "%HAVEN_DATA_DIR%" mkdir "%HAVEN_DATA_DIR%"
set "PORT=3000"

rem Prefere o Node embutido pelo instalador; sem ele, usa o Node do sistema.
set "NODE_EXE=%~dp0runtime\node.exe"
if not exist "%NODE_EXE%" (
    where node >nul 2>&1
    if not errorlevel 1 set "NODE_EXE=node"
)

if not exist "%NODE_EXE%" if /i not "%NODE_EXE%"=="node" (
    echo.
    echo  [ERRO] Node.js nao encontrado.
    echo  Reinstale o Covilcord ou instale o Node.js em https://nodejs.org
    echo.
    pause
    exit /b 1
)

echo.
echo  ========================================
echo        O COVIL - COVILCORD
echo  ========================================
echo.
echo  Iniciando o servidor...
echo  Endereco: https://localhost:3000
echo  Dados:    %HAVEN_DATA_DIR%
echo.
echo  Mantenha esta janela aberta enquanto o Covil estiver no ar.
echo  Para desligar, feche a janela ou aperte Ctrl+C.
echo.

rem Abre o navegador depois de alguns segundos, dando tempo de o servidor subir.
start "" /min cmd /c "timeout /t 4 /nobreak >nul && start https://localhost:3000"

"%NODE_EXE%" server.js

echo.
echo  O servidor foi encerrado.
pause
