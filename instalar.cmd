@echo off
if not exist "%~dp0instalar.ps1" (
  echo Primero extrae el ZIP completo en una carpeta y abre instalar.cmd desde ella.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0instalar.ps1"
pause
