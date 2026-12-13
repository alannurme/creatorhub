@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title CreatorHub

echo.
echo   CreatorHub - local workbench
echo   ------------------------------------------------
echo   Starting the local server (no browser will be opened).
echo   When it is ready, open this address in your own browser:
echo       http://127.0.0.1:8000
echo.
echo   Keep this window open while you use CreatorHub.
echo   Press Ctrl+C (or close this window) to stop it.
echo.
echo   ------------------------------------------------
echo.

call "%~dp0start.cmd" start --no-open

echo.
echo   CreatorHub has stopped. Press any key to close.
pause >nul
