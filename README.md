# ytm

Tus «Me gusta» de YouTube Music en la terminal: los lista, filtra al escribir y los reproduce sin abrir la app web.

- **macOS:** en uso.
- **Windows 10/11 (64 bits):** adaptado, pero **todavía sin probar en un equipo real**.

`ytm` no contiene ni pide contraseñas. Lee la sesión de YouTube que ya tengas abierta en tu navegador, así que cada persona ve sus propias favoritas. La sesión solo se usa para leer esa lista; las canciones se bajan sin ella.

## Instalar en Windows

1. Abre **PowerShell** y ejecuta estas líneas, una por una:

   ```powershell
   winget install Python.Python.3.14
   winget install yt-dlp.yt-dlp
   winget install Mozilla.Firefox
   ```

   `yt-dlp` instala también FFmpeg (que incluye el reproductor, `ffplay`) y Deno.

2. **Cierra PowerShell y ábrelo de nuevo**, para que encuentre los programas nuevos. Después ejecuta:

   ```powershell
   py -3.14 -m pip install windows-curses
   ```

3. Abre **Firefox**, entra en <https://music.youtube.com> e inicia sesión con tu cuenta. Tiene que ser Firefox: Chrome y Edge cifran sus cookies y `yt-dlp` normalmente no puede leerlas.

4. Descarga este proyecto: botón verde **Code → Download ZIP**. Extrae el ZIP en una carpeta, por ejemplo `Documentos\ytm`.

5. En esa carpeta, escribe `powershell` en la barra de direcciones del Explorador, pulsa Enter y comprueba la instalación:

   ```powershell
   .\ytm.cmd --prueba
   ```

   Debe responder `ytm: autocomprobación correcta`.

6. Ábrelo con doble clic en **`ytm.cmd`** o con `.\ytm.cmd`. La primera vez tarda un poco, porque carga tus favoritas.

Las canciones se guardan en `C:\Users\TU_USUARIO\ytm`. Para usar otra carpeta (la que la contiene debe existir), ejecuta esto y vuelve a abrir la ventana:

```powershell
setx YTM_DIR "D:\Musica\ytm"
```

## Instalar en macOS

```sh
brew install python yt-dlp ffmpeg
git clone https://github.com/IngusX/ytm.git
cd ytm
YTM_DIR="$HOME/Music/ytm" ./ytm
```

Usa la sesión de Safari; para otro navegador, `YTM_BROWSER=firefox`. La terminal puede necesitar «Acceso total al disco» para leer las cookies de Safari. Sin `YTM_DIR`, las canciones van a `/Volumes/App/ytm` o, si ese disco no existe, a una carpeta temporal que se borra al salir.

## Teclas

| Tecla | Qué hace |
|---|---|
| Escribir | Filtra la lista |
| Enter | Reproduce la canción marcada y sigue con la lista |
| Tab | Pausa y continúa |
| Ctrl-N | Siguiente |
| Ctrl-A | Pone la canción a la cola |
| Ctrl-B | Busca en YouTube |
| Ctrl-T | Radio: canciones parecidas a la marcada |
| Ctrl-R | Actualiza las favoritas |
| Esc | Limpia la búsqueda o vuelve a las favoritas |
| Ctrl-C | Sale |

## Si algo falla

| Problema | Solución |
|---|---|
| «Falta instalar yt-dlp» o «ffplay» | Cierra la ventana y abre otra. Si sigue igual, repite el paso 1. |
| `No module named '_curses'` | `py -3.14 -m pip install windows-curses` |
| «No se pudieron leer tus favoritas» | Comprueba que en Firefox tienes la sesión abierta en music.youtube.com. |
| Dejó de bajar canciones | Windows: `winget upgrade yt-dlp.yt-dlp`. macOS: `brew upgrade yt-dlp`. |
| Una canción se salta | YouTube ya no la tiene disponible, o pide sesión para esa canción. |

Una canción nueva tarda unos segundos en empezar, porque se baja entera antes de sonar. La segunda vez suena al momento y sin conexión.

Descargar contenido puede ir contra las condiciones de uso de YouTube; úsalo bajo tu responsabilidad.
