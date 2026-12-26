@echo off
title Install dotfiles

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1"
set "exit_code=%errorlevel%"

echo.
pause
exit /b %exit_code%
