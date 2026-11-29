@echo off
REM =====================================================================
REM  XAUTO - Jogar pelo VIctory-NVIDIA (estavel, DLSS + Frame Generation)
REM
REM  Este e o runtime recomendado para jogar: mais estavel, com
REM  upscaling e geracao de quadros.
REM
REM  F1 no jogo = menu de opcoes    F3 = estatisticas
REM =====================================================================
setlocal
cd /d "%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0lib\jogar.ps1" -Runner Victory %*
set RC=%ERRORLEVEL%
if %RC% neq 0 pause
endlocal
exit /b %RC%
