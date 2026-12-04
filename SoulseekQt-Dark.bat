@echo off
rem ==== Lanza SoulseekQt en modo oscuro (Windows) ====
rem Coloca este .bat junto a dark.qss y haz doble clic.
setlocal
set "QSS=%~dp0dark.qss"
set "EXE="

if exist "%ProgramFiles%\SoulseekQt\SoulseekQt.exe" set "EXE=%ProgramFiles%\SoulseekQt\SoulseekQt.exe"
if not defined EXE if exist "%ProgramFiles(x86)%\SoulseekQt\SoulseekQt.exe" set "EXE=%ProgramFiles(x86)%\SoulseekQt\SoulseekQt.exe"
if not defined EXE if exist "%LOCALAPPDATA%\Programs\SoulseekQt\SoulseekQt.exe" set "EXE=%LOCALAPPDATA%\Programs\SoulseekQt\SoulseekQt.exe"
if not defined EXE if exist "%~dp0SoulseekQt.exe" set "EXE=%~dp0SoulseekQt.exe"

if not defined EXE (
  echo No encontre SoulseekQt.exe.
  echo Edita este archivo y pon la ruta correcta en la variable EXE,
  echo o copia este .bat y dark.qss a la carpeta donde esta SoulseekQt.exe.
  pause
  exit /b 1
)

start "" "%EXE%" -style fusion -platform windows:darkmode=2 -stylesheet "%QSS%"

rem Barra de titulo oscura (la dibuja Windows, no Qt)
if exist "%~dp0dark-titlebar.ps1" (
  start "" /min powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0dark-titlebar.ps1"
)
