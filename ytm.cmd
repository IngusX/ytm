@py -3.14 "%~dp0ytm" %*
@if errorlevel 1 (
  echo.
  echo Si falta algun programa, abre instalar.cmd, en esta misma carpeta.
  pause
)
