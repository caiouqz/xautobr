@echo off
REM =====================================================================
REM  XAUTO - Jogar pelo XSEmu (mais FPS brutos, experimental)
REM
REM  Primeiro carregamento: ~4 minutos compilando pipelines.
REM  A janela parece travada - nao esta.
REM
REM  FECHE O NAVEGADOR antes: o XSEmu precisa de ~17 GB de memoria
REM  de commit livre, ou fica em 0.0 fps sem avisar.
REM =====================================================================
setlocal
cd /d "%~dp0"

if "%~1"=="" goto :core
if /i "%~1"=="/ui" goto :ui

:core
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0lib\jogar.ps1" -Runner XSEmu %*
set RC=%ERRORLEVEL%
if %RC% neq 0 pause
endlocal
exit /b %RC%

:ui
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0lib\jogar.ps1" -Runner XSEmu -Janela
endlocal
exit /b 0
