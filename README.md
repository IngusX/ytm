# ytm

Tus «Me gusta» de YouTube Music en la terminal: los lista, filtra al escribir y los reproduce sin abrir la app web.

### [⬇ Descargar ytm para Windows](https://github.com/IngusX/ytm/archive/refs/heads/main.zip)

Siempre baja la última versión. Después, sigue los pasos de [Instalar en Windows](#instalar-en-windows).

![ytm en la terminal de macOS, con una canción sonando y guardada como favorita](img/ytm-mac.png)

*Captura de `ytm` funcionando en macOS: ▶ marca la canción que suena y ♥, las que guardas con Ctrl-F.*

![ytm en Windows 11, con los resultados de una búsqueda en YouTube](img/ytm-windows.png)

*Captura de `ytm` funcionando en Windows 11, con una búsqueda en YouTube.*

- **macOS:** en uso.
- **Windows 10/11 (64 bits):** en uso; el instalador (`instalar.cmd`) y el actualizador (`actualizar.cmd`) están probados en Windows 11.

`ytm` no contiene ni pide contraseñas. Lee la sesión de YouTube que ya tengas abierta en tu navegador, así que cada persona ve sus propias favoritas. Sin sesión, o sin ningún «Me gusta», se abre igual y puedes buscar canciones en YouTube. La sesión solo se usa para leer esa lista; las canciones se bajan sin ella.

## Novedades

**1 de enero de 2027**

- **Después de una búsqueda suena su radio.** Al reproducir un resultado de Ctrl-B, después suenan canciones parecidas. Antes seguían los demás resultados, que solían ser la misma canción en otros canales. Ctrl-L hace lo mismo, con la radio mezclada.
- **Si YouTube bloquea la conexión** (aviso «YouTube bloquea esta conexión por ahora»), `ytm` prueba una vez por la otra vía (IPv6, o IPv4 si ya iba por IPv6). Si tampoco puede, durante 10 minutos sigue solo con las canciones ya guardadas, sin insistir, y lo dice en pantalla.
- **Cada bloqueo queda anotado** con su hora en `~/.cache/ytm/bloqueos.tsv`, junto con cuántas peticiones había hecho `ytm` en la hora anterior, para saber después qué los provoca.

La respuesta al bloqueo todavía no se ha visto frente a un bloqueo real, y estas novedades aún no están comprobadas en Windows. Para tenerlas en Windows, abre `actualizar.cmd`; en macOS, `git pull`.

## Por qué existe

`ytm` nació de una necesidad concreta: escuchar música gastando muy poca memoria RAM. En un equipo de 8 GB, tener un navegador abierto solo para la música se nota.

| Reproduciendo una canción | Memoria | Frente a `ytm` |
|---|---:|---:|
| **`ytm`** | **24 MB** | — |
| Google Chrome, solo con YouTube Music | 460 MB | 19 veces más |
| Opera GX, solo con YouTube Music | 915 MB | 38 veces más |
| App web de YouTube Music (Safari), abierta **sin reproducir** | 387 MB | 16 veces más |

Si el navegador ya está abierto para otras cosas, lo que cuenta es la pestaña: YouTube Music añadió unos 200 MB en Chrome y unos 240 MB en Opera GX.

**Al descargar, `ytm` gasta más.** La primera vez que suena una canción hay que bajarla: durante unos 10 segundos usa unos 115 MB adicionales, con un pico de entre 385 y 460 MB que dura menos de un segundo. Después vuelve a 24 MB. Las canciones ya guardadas no pasan por eso.

*Medido el 31-12-2026 en un Mac M2 de 8 GB con macOS 27.3.1, sumando con `footprint` todos los procesos de cada programa. Chrome y Opera GX, con un perfil nuevo, sin extensiones añadidas ni sesión iniciada. No incluye la ventana de la terminal. Son cifras orientativas: cambian según el equipo, la versión y las extensiones, y en Windows no se han medido.*

## Instalar en Windows

1. **[Descarga ytm](https://github.com/IngusX/ytm/archive/refs/heads/main.zip)**. Extrae el ZIP en una carpeta, por ejemplo `Documentos\ytm`.

2. Haz doble clic en **`instalar.cmd`**. Muestra qué programas necesita `ytm`, cuáles faltan y, si aceptas, los instala, comprueba que todo funciona y ofrece crear un acceso directo en el escritorio. Si Windows muestra un aviso por ser un archivo descargado, elige **Más información → Ejecutar de todas formas**.

3. Abre `ytm` con el acceso directo o con doble clic en **`ytm.cmd`**.

Así se ve el instalador:

1. Comprueba qué falta y pide permiso para instalarlo.

   ![El instalador muestra los programas que faltan y pregunta si los instala](img/instalador-1.png)

2. Descarga e instala cada programa. Puede tardar unos minutos.

   ![Descarga de yt-dlp, Deno y FFmpeg](img/instalador-2.png)

3. Comprueba que `ytm` funciona. Después pregunta si quieres un acceso directo en el escritorio (esa pregunta es nueva y no sale en la captura).

   ![Mensaje «Todo listo» al terminar la instalación](img/instalador-3.png)

### Ver tus «Me gusta» (opcional)

Inicia sesión en <https://music.youtube.com> con tu navegador predeterminado, ciérralo y pulsa Ctrl-R en `ytm`. Si no puede leer la sesión, `ytm` lo dice: Chrome y Edge pueden cifrarla de forma que `yt-dlp` no la lea. En ese caso, inicia sesión en **Firefox**, aunque no sea tu navegador habitual. Para elegir otro, `setx YTM_BROWSER "opera"` y vuelve a abrir la ventana.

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

Al reproducir una canción, `ytm` la baja entera y, mientras suena, baja la siguiente de la lista, sea de tus favoritas, de una búsqueda o de la radio. No baja nada más por adelantado. Las canciones se quedan en el disco (unos 3-5 MB cada una) hasta que las borres.

Se guardan en `C:\Users\TU_USUARIO\ytm`, que se crea sola. Para usar otra carpeta (la que la contiene debe existir), ejecuta esto y vuelve a abrir la ventana:

```powershell
setx YTM_DIR "D:\Musica\ytm"
```

## Actualizar en Windows

1. Cierra `ytm` con Ctrl-C.
2. Abre la carpeta donde lo instalaste y haz doble clic en **`actualizar.cmd`**.
3. Espera a que diga «Todo listo» y abre `ytm` como siempre.

Descarga la última versión de `ytm`, comprueba que funciona en tu equipo antes de reemplazar la anterior y actualiza también `yt-dlp`, el programa que baja las canciones. Hazlo también si las canciones dejan de bajar: suele ser porque `yt-dlp` se quedó antiguo.

Tus canciones, tus favoritas ♥ y el acceso directo se conservan.

**¿No tienes `actualizar.cmd`?** Tu versión es anterior. Solo por esta vez:

1. Cierra `ytm`.
2. **[Descarga el ZIP](https://github.com/IngusX/ytm/archive/refs/heads/main.zip)**.
3. Extráelo en la misma carpeta de antes y acepta reemplazar los archivos. `ytm.cmd` tiene que quedar donde estaba, no dentro de otra carpeta `ytm-main`.
4. Haz doble clic en `actualizar.cmd`.

Si lo extraes en otra carpeta, abre `instalar.cmd` desde ella y acepta crear el acceso directo: el anterior seguiría abriendo la versión vieja.

## Instalar en macOS

```sh
brew install python yt-dlp ffmpeg
git clone https://github.com/IngusX/ytm.git
cd ytm
./ytm
```

Usa la sesión de Safari; para otro navegador, `YTM_BROWSER=firefox`. La terminal puede necesitar «Acceso total al disco» para leer las cookies de Safari. Las canciones se guardan en la carpeta `ytm` de Música. Para usar otra, añade `export YTM_DIR="/ruta/ytm"` a `~/.zshenv`; si está en un disco externo desconectado, van a una carpeta temporal que se borra al salir.

Para actualizar, en la carpeta de `ytm`: `git pull && brew upgrade yt-dlp`.

## Favoritas propias

Con **Ctrl-F** guardas la canción marcada en tus favoritas de `ytm`, también desde una búsqueda o la radio. Aparecen con ♥ al principio de la lista, antes de tus «Me gusta» de YouTube. Ctrl-F otra vez la quita.

No necesitan sesión y solo existen en ese equipo: no se añaden a tu cuenta de YouTube Music ni se ven en la app o la web. Se guardan en `.config/ytm/propias.tsv`, dentro de tu carpeta de usuario; copia ese archivo para llevarlas a otro equipo.

## Mostrar en Discord lo que escuchas

Viene **apagado**. Si lo enciendes, tu perfil de Discord muestra el título y el artista de lo que suena, y los ve cualquiera que pueda ver tu actividad.

| | Windows (en PowerShell, dentro de la carpeta de `ytm`) | macOS (en la carpeta de `ytm`) |
|---|---|---|
| **Encender** | `.\ytm.cmd --discord si` | `./ytm --discord si` |
| **Apagar** | `.\ytm.cmd --discord no` | `./ytm --discord no` |
| **Ver cómo está** | `.\ytm.cmd --discord` | `./ytm --discord` |

Después, cierra `ytm` y vuelve a abrirlo. La elección se conserva al actualizar.

**En Discord tiene que estar activada la opción «Compartir mi actividad»**; sin ella, la canción no se ve aunque `ytm` la envíe. Está en **Ajustes → Privacidad de la actividad**, en el apartado **Qué actividad comparto**. Las otras opciones de ese apartado no hacen falta.

Necesita la aplicación de Discord abierta en el mismo equipo; con Discord en el navegador no funciona. Al pausar o cerrar `ytm`, la canción se quita.

## Teclas

| Tecla | Qué hace |
|---|---|
| Escribir | Filtra la lista |
| Enter | Reproduce la canción marcada y sigue con la lista |
| Ctrl-L | Reproduce en orden aleatorio la lista que ves: tus favoritas, lo que hayas filtrado o la radio; en una búsqueda, la canción marcada y luego su radio mezclada. Otra vez Ctrl-L la vuelve a mezclar; Enter vuelve al orden normal |
| Tab | Pausa y continúa |
| Ctrl-N | Siguiente |
| Ctrl-A | Pone la canción a la cola |
| Ctrl-F | Guarda la canción en tus favoritas de `ytm` (♥) o la quita |
| Ctrl-B | Busca en YouTube. Al reproducir un resultado, después suenan canciones parecidas (su radio), no los demás resultados, que suelen ser la misma canción en otros canales |
| Ctrl-T | Radio: canciones parecidas a la marcada |
| Ctrl-R | Actualiza los «Me gusta» de YouTube |
| Esc | Limpia la búsqueda o vuelve a las favoritas |
| Ctrl-C | Sale |

## Si algo falla

| Problema | Solución |
|---|---|
| «Falta instalar yt-dlp» o «ffplay» | Windows: abre `instalar.cmd`. macOS: `brew install yt-dlp ffmpeg`. |
| `No module named '_curses'` | Abre `instalar.cmd`. |
| «Para ver tus «Me gusta»…» | Puedes buscar canciones igualmente. Para ver las tuyas, sigue lo que dice el aviso; la cuenta debe tener al menos un «Me gusta». |
| Dejó de bajar canciones | Windows: abre `actualizar.cmd`. macOS: `brew upgrade yt-dlp`. |
| «Revisa la salida de audio» | No se pudo reproducir: comprueba que los altavoces o auriculares estén conectados y vuelve a pulsar Enter. Si solo pasa con una canción, su archivo puede estar dañado: bórralo de la carpeta de las canciones y se bajará de nuevo. |
| «YouTube bloquea esta conexión por ahora» | YouTube desconfía de tu dirección de internet; no es un fallo de `ytm`. Apaga la VPN, reinicia el router o espera unas horas. Antes de avisar, `ytm` prueba por IPv6; si tampoco puede, durante 10 minutos, o hasta que una descarga vuelva a funcionar, sigue solo con las canciones ya guardadas (si no queda ninguna en la cola, se detiene). Cada bloqueo queda anotado con su hora en `~/.cache/ytm/bloqueos.tsv`. |
| Una canción se salta | YouTube ya no la tiene disponible, o pide sesión para esa canción. |

Una canción nueva tarda unos segundos en empezar, porque se baja entera antes de sonar. La segunda vez suena al momento y sin conexión.

Descargar contenido puede ir contra las condiciones de uso de YouTube; úsalo bajo tu responsabilidad.
