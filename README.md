# ytm

Tus «Me gusta» de YouTube Music en la terminal: los lista, filtra al escribir y los reproduce sin abrir la app web.

- **macOS:** en uso.
- **Windows 10/11 (64 bits):** instalado en dos equipos. El instalador (`instalar.cmd`) es nuevo y **todavía no se ha probado en Windows**.

`ytm` no contiene ni pide contraseñas. Lee la sesión de YouTube que ya tengas abierta en tu navegador, así que cada persona ve sus propias favoritas. Sin sesión, o sin ningún «Me gusta», se abre igual y puedes buscar canciones en YouTube. La sesión solo se usa para leer esa lista; las canciones se bajan sin ella.

## Instalar en Windows

1. Descarga este proyecto: botón verde **Code → Download ZIP**. Extrae el ZIP en una carpeta, por ejemplo `Documentos\ytm`.

2. Haz doble clic en **`instalar.cmd`**. Muestra qué programas necesita `ytm`, cuáles faltan y, si aceptas, los instala y comprueba que todo funciona. Si Windows muestra un aviso por ser un archivo descargado, elige **Más información → Ejecutar de todas formas**.

3. Abre `ytm` con doble clic en **`ytm.cmd`**.

### Ver tus «Me gusta» (opcional)

Inicia sesión en <https://music.youtube.com> y pulsa Ctrl-R en `ytm`. Prueba primero tu navegador predeterminado y después Firefox. Chrome y Edge cifran sus cookies y `yt-dlp` normalmente no puede leerlas: en ese caso, inicia sesión en **Firefox**, aunque no sea tu navegador habitual. Para elegir otro, `setx YTM_BROWSER "opera"` y vuelve a abrir la ventana.

### Instalar a mano

En PowerShell:

```powershell
winget install Python.Python.3.14
winget install yt-dlp.yt-dlp
```

`yt-dlp` instala también FFmpeg (que incluye el reproductor, `ffplay`) y Deno. **Cierra PowerShell, ábrelo de nuevo** en la carpeta de `ytm` y ejecuta:

```powershell
py -3.14 -m pip install windows-curses
.\ytm.cmd --prueba
```

Debe responder `ytm: autocomprobación correcta`.

### Carpeta de las canciones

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
| «Falta instalar yt-dlp» o «ffplay» | Windows: abre `instalar.cmd`. macOS: `brew install yt-dlp ffmpeg`. |
| `No module named '_curses'` | Abre `instalar.cmd`. |
| «Aviso: sin favoritas en…» | Puedes buscar canciones igualmente. Para ver las tuyas, inicia sesión en music.youtube.com (en Windows, mejor con Firefox), dale «Me gusta» a alguna y pulsa Ctrl-R. |
| Dejó de bajar canciones | Windows: `winget upgrade yt-dlp.yt-dlp`. macOS: `brew upgrade yt-dlp`. |
| Una canción se salta | YouTube ya no la tiene disponible, o pide sesión para esa canción. |

Una canción nueva tarda unos segundos en empezar, porque se baja entera antes de sonar. La segunda vez suena al momento y sin conexión.

Descargar contenido puede ir contra las condiciones de uso de YouTube; úsalo bajo tu responsabilidad.
