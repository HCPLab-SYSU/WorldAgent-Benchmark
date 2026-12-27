@echo off
setlocal DisableDelayedExpansion
if not exist "%~dp0EbonyManor.exe" goto incomplete
if not exist "%~dp0EbonyManor.pck" goto incomplete
if not exist "%~dp0runtime\ManorKernel.exe" goto incomplete
start "" "%~dp0EbonyManor.exe" -- --detective --lang=en --voice=en
exit /b %errorlevel%

:incomplete
echo Please extract the complete archive before starting the game.
pause
exit /b 1
