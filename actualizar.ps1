# Updater for Windows: downloads the latest ytm from GitHub over this folder and upgrades yt-dlp with winget.
# Songs and favourites live in other folders, so they are not touched.
# Saved as UTF-8 with BOM: without it, Windows PowerShell 5.1 garbles the accents.

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'  # the progress bar makes downloads many times slower in PowerShell 5.1

Write-Host "`nActualizador de ytm`n"

if (Test-Path (Join-Path $PSScriptRoot '.git')) {
    Write-Host 'Esta carpeta es una copia de git: actualízala con «git pull».' -ForegroundColor Yellow
    exit 1
}

$lock = Join-Path $HOME '.cache/ytm/abierto'
if (Test-Path $lock) {
    try { [IO.File]::Open($lock, 'Open', 'ReadWrite', 'None').Close() }  # ytm keeps this file open while it runs
    catch {
        Write-Host 'ytm está abierto. Ciérralo con Ctrl-C y vuelve a abrir actualizar.cmd.' -ForegroundColor Yellow
        exit 1
    }
}

$updated = $false
$temp = Join-Path ([IO.Path]::GetTempPath()) "ytm-$([guid]::NewGuid())"
try {
    Write-Host '1. Descargando la última versión de ytm...' -ForegroundColor Cyan
    New-Item -ItemType Directory $temp | Out-Null
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -UseBasicParsing 'https://github.com/IngusX/ytm/archive/refs/heads/main.zip' -OutFile (Join-Path $temp 'ytm.zip')
    Expand-Archive (Join-Path $temp 'ytm.zip') $temp
    $new = Join-Path $temp 'ytm-main'

    Write-Host '2. Comprobando que funciona en este equipo...' -ForegroundColor Cyan
    & py -3.14 (Join-Path $new 'ytm') --prueba  # before replacing anything: a version that fails here must not be installed. Not piped: PowerShell would garble the accents
    if ($LASTEXITCODE -ne 0) { throw 'la versión nueva no pasó la comprobación, así que se conserva la que tenías.' }
    Copy-Item (Join-Path $new '*') $PSScriptRoot -Recurse -Force
    $updated = $true
    Write-Host '[OK] ytm actualizado' -ForegroundColor Green
} catch {
    Write-Host "`nNo se pudo actualizar ytm: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host 'Comprueba la conexión y vuelve a abrir actualizar.cmd. Si falta algún programa, abre instalar.cmd.'  # and on to yt-dlp: it is what usually brings the songs back
} finally {
    Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "`n3. Actualizando yt-dlp, el programa que baja las canciones..." -ForegroundColor Cyan
$code = 1
if (Get-Command winget -ErrorAction SilentlyContinue) {
    & winget upgrade --exact --id yt-dlp.yt-dlp --source winget --accept-source-agreements --accept-package-agreements | Out-Host
    $code = $LASTEXITCODE
}
if ($code -notin 0, -1978335189) {  # the second one: there is nothing newer
    Write-Host "`nyt-dlp no se pudo actualizar. Si las canciones no bajan, vuelve a abrir actualizar.cmd." -ForegroundColor Yellow
    exit 1
}
Write-Host '[OK] yt-dlp al día' -ForegroundColor Green
if (-not $updated) {
    Write-Host "`nyt-dlp está al día, pero ytm no terminó de actualizarse: el motivo está más arriba. Vuelve a abrir actualizar.cmd." -ForegroundColor Yellow
    exit 1
}
Write-Host "`nTodo listo. Abre ytm como siempre." -ForegroundColor Green
