@echo off
REM =====================================================================
REM  XAUTO - Instalador automatico do GTA6
REM
REM  Clique duas vezes. Se pedir permissao de Administrador, aceite
REM  (necessario para pagefile e HAGS).
REM
REM  Argumentos uteis:
REM    /diagnostico   so checa o PC, nao instala nada
REM    /desfazer      reverte pagefile e HAGS ao estado original
REM    /sim           instala sem perguntar nada
REM    /pasta "D:\jogo"   pasta onde esta game_scarlett_master.exe
REM =====================================================================
setlocal EnableDelayedExpansion

set "HERE=%~dp0"
set "PSARGS=-NoProfile -ExecutionPolicy Bypass -File "%HERE%lib\install.ps1""

REM ---- argumentos ----
:parse
if "%~1"=="" goto :run
if /i "%~1"=="/diagnostico" (
    set "PSARGS=!PSARGS! -Diagnostico"
    shift & goto :parse
)
if /i "%~1"=="/desfazer" (
    set "PSARGS=!PSARGS! -Desfazer"
    shift & goto :parse
)
if /i "%~1"=="/sim" (
    set "PSARGS=!PSARGS! -Sim"
    shift & goto :parse
)
if /i "%~1"=="/pasta" (
    set "PSARGS=!PSARGS! -PastaJogo "%~2""
    shift & shift & goto :parse
)
shift & goto :parse

:run
echo.
echo  ============================================================
echo   XAUTO - instalador do GTA6 (VIctory + XSEmu)
echo  ============================================================
echo.

REM ---- eleva para Administrador se ainda nao for ----
net session >nul 2>&1
if errorlevel 1 (
    echo  Pedindo permissao de Administrador...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -Verb RunAs -FilePath '%~f0' -ArgumentList '%*'"
    exit /b 0
)

powershell %PSARGS%
set RC=%ERRORLEVEL%

echo.
if %RC% neq 0 (
    echo  A instalacao terminou com codigo %RC%.
    echo  Veja o log em: %ProgramData%\XAUTO\logs
) else (
    echo  Concluido.
)
echo.
pause
endlocal
