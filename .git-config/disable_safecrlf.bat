@echo off
title Disable Git safecrlf warnings

git config --global core.safecrlf false
if errorlevel 1 (
    echo ERROR: could not update the global Git configuration. Is Git installed?
    pause
    exit /b 1
)

echo Done! core.safecrlf is now set to false in the global Git configuration.
pause
