# Step-by-step installer for Windows: checks what ytm needs, says what is missing and installs it with winget.
# Saved as UTF-8 with BOM: without it, Windows PowerShell 5.1 garbles the accents.

function Test-Python($code) {
    if (-not (Get-Command py -ErrorAction SilentlyContinue)) { return $false }
    & py -3.14 -c $code 2>$null | Out-Null
    return $LASTEXITCODE -eq 0
}

function Install-Package($id) {
    & winget install --exact --id $id --source winget --accept-source-agreements --accept-package-agreements | Out-Host
}

$steps = @(
    @{ Name = 'Python 3.14'; Use = 'hace funcionar ytm'
       Test = { Test-Python 'pass' }; Install = { Install-Package 'Python.Python.3.14' } }
    @{ Name = 'windows-curses'; Use = 'dibuja la lista en la ventana'
       Test = { Test-Python 'import curses' }; Install = { & py -3.14 -m pip install windows-curses | Out-Host } }
    @{ Name = 'yt-dlp'; Use = 'busca y baja las canciones'
       Test = { [bool](Get-Command yt-dlp -ErrorAction SilentlyContinue) }; Install = { Install-Package 'yt-dlp.yt-dlp' } }
    @{ Name = 'ffplay'; Use = 'reproduce el sonido (viene dentro de FFmpeg)'
       Test = { [bool](Get-Command ffplay -ErrorAction SilentlyContinue) }; Install = { Install-Package 'yt-dlp.FFmpeg' } }
)

Write-Host "`nInstalador de ytm`n"
Write-Host 'ytm necesita estos programas:'
$missing = 0
foreach ($s in $steps) {
    if (& $s.Test) { Write-Host "  [OK]    $($s.Name): $($s.Use)" -ForegroundColor Green }
    else { Write-Host "  [FALTA] $($s.Name): $($s.Use)" -ForegroundColor Yellow; $missing++ }
}

if ($missing) {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        Write-Host "`nFalta winget, el instalador de Windows. Instala «Instalador de aplicación» desde Microsoft Store y vuelve a abrir instalar.cmd." -ForegroundColor Red
        exit 1
    }
    if ((Read-Host "`n¿Instalo lo que falta? (S/N)") -notmatch '^\s*[sy]') { Write-Host 'No se instaló nada.'; exit 1 }
    foreach ($s in $steps) {
        if (& $s.Test) { continue }  # checked again: yt-dlp brings ffplay with it
        Write-Host "`nInstalando $($s.Name)..." -ForegroundColor Cyan
        & $s.Install
        # a window that is already open does not see programs installed later
        $env:Path = (@($env:Path) + [Environment]::GetEnvironmentVariable('Path', 'Machine') + [Environment]::GetEnvironmentVariable('Path', 'User')) -join ';'
        if (-not (& $s.Test)) {
            Write-Host "`n$($s.Name) sigue sin aparecer. Cierra esta ventana y abre instalar.cmd otra vez; si se repite, el motivo está en los mensajes de arriba." -ForegroundColor Red
            exit 1
        }
        Write-Host "[OK] $($s.Name)" -ForegroundColor Green
    }
}

Write-Host "`nComprobando ytm..."
& py -3.14 (Join-Path $PSScriptRoot 'ytm') --prueba
if ($LASTEXITCODE -ne 0) {
    Write-Host 'La comprobación falló: el motivo está en los mensajes de arriba.' -ForegroundColor Red
    exit 1
}
Write-Host "`nTodo listo. Abre ytm con doble clic en ytm.cmd." -ForegroundColor Green

if ((Read-Host "`n¿Creo un acceso directo a ytm en el escritorio? (S/N)") -match '^\s*[sy]') {
    try {
        # asked to Windows: with OneDrive the desktop is not in the user's folder
        $link = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path ([Environment]::GetFolderPath('Desktop')) 'ytm.lnk'))
        $link.TargetPath = Join-Path $PSScriptRoot 'ytm.cmd'
        $link.WorkingDirectory = $PSScriptRoot
        $link.Save()
        Write-Host 'Acceso directo creado. Si mueves la carpeta de ytm, abre instalar.cmd otra vez para rehacerlo.' -ForegroundColor Green
    } catch {
        Write-Host "No se pudo crear el acceso directo: $($_.Exception.Message)" -ForegroundColor Yellow
    }
}
Write-Host @'

Tus «Me gusta» son opcionales: sin ellos, ytm se abre igual y puedes buscar canciones.
Para verlos, inicia sesión en https://music.youtube.com. ytm prueba tu navegador
predeterminado y después Firefox. Chrome y Edge no suelen dejar leer la sesión:
si no aparecen, inicia sesión en Firefox.
'@
