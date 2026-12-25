@echo off
title Enable classic context menu - Windows 11

reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /f /ve >nul
if errorlevel 1 (
    echo ERROR: could not modify the Registry.
    pause
    exit /b 1
)

echo Done! The classic context menu has been enabled for user %USERNAME%.
echo.
echo Explorer must be restarted for the change to take effect.
echo Restarting it will close any open File Explorer windows.
choice /c YN /n /m "Restart Explorer now? [Y/N] "
if errorlevel 2 goto skip_restart

echo Restarting Explorer...
taskkill /f /im explorer.exe >nul 2>&1
start "" "%windir%\explorer.exe"
echo Explorer has been restarted.
goto end

:skip_restart
echo Explorer was not restarted. The change will take effect after you restart Explorer or sign in again.

:end
pause
