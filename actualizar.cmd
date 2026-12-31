@echo off
if not exist "%~dp0actualizar.ps1" (
  echo Primero extrae el ZIP completo en una carpeta y abre actualizar.cmd desde ella.
  pause
  exit /b 1
)
rem One single line: the update replaces this file, and cmd would go on reading the new one halfway
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0actualizar.ps1" & pause & exit /b
