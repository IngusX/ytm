# Instructions for agents

`ytm` is a single-file Python program (standard library only, plus `windows-curses` on Windows) that lists and plays the user's YouTube Music likes. `yt-dlp` lists and downloads; `ffplay` plays.

## Installing it for someone

Follow the README section for their system (on Windows, `instalar.cmd` installs what is missing). Then:

1. Run `ytm --prueba` (Windows: `.\ytm.cmd --prueba`). It makes no sound and uses no network, but does exercise pausing, stopping and process clean-up, and runs the real `ui()` with a made-up screen, clock and player (`test_ui`). The Windows updater relies on it before replacing anything, so a new key needs its case there.
2. Check that `yt-dlp --version` and `ffplay -version` work in a new terminal.
3. Optional, only to see their likes: ask the user to sign in to music.youtube.com in their own browser. Never ask for their password, and never export their cookies to a file.
4. Ask the user to open `ytm` themselves: it is interactive and plays sound.

## Private data: never commit, print or upload

- Browser cookies or any `cookies.txt`.
- `~/.cache/ytm/favoritas.tsv` (the user's likes).
- `~/.cache/ytm/bloqueos.tsv` (when YouTube blocked the connection, and how many requests `ytm` had made in the hour before).
- `~/.config/ytm/propias.tsv` (the favourites kept with Ctrl-F). It is the only copy: never delete or overwrite it.
- Downloaded songs (`YTM_DIR`).

## Windows status

`instalar.cmd`, `actualizar.cmd` and `ytm --prueba` have run correctly on Windows 11 (2026-12-31), and the table is aligned, also with Japanese titles. The default browser detection (`browsers()`) works there too. Still NOT confirmed there; check these first:

- The installer's desktop shortcut.
- Reading a signed-in Chrome or Edge.
- `discord_pipe()`: the named pipe of Discord (tested on macOS only).
- Ctrl-F: some Windows consoles may keep that key for their own search.
- `pause()`: `NtSuspendProcess` / `NtResumeProcess` on ffplay.
- `stop()`: `taskkill /T`, because `yt-dlp.exe` works in a child process.
- `watch_over()`: a job object that ends ffplay when ytm dies. Close the window while a song plays; no `ffplay.exe` may remain.
- Resizing the window, Esc, Backspace and Ctrl-C inside `windows-curses`.
- The answer to a YouTube block: the retry with `--force-ipv6`, and the `bloqueos.tsv` log.
- The radio that follows a song picked from a search (Enter or Ctrl-L on a result of Ctrl-B).
- Python is pinned to 3.14 in `ytm.cmd` and `instalar.ps1`: `windows-curses` 2.4.2 has no build for 3.15.

Once it has been verified, update this section and the status line in the README.

## Changing the code

- Keep it one file with no new dependencies. Comments in English, interface text in Spanish.
- Platform differences go behind `WINDOWS`; macOS behaviour must not change.
- Showing the song on Discord stays off until the user runs `ytm --discord si`: it makes public what they listen to.
- Downloads run without the user's session on purpose, to avoid putting their account at risk. Do not add cookies to `DOWNLOAD`. For the same reason Ctrl-F keeps a local list and never likes anything on YouTube.
- When YouTube blocks the connection («not a bot»), `ytm` tries that song once over the other kind of address (IPv6, or IPv4 if it was on IPv6) and otherwise plays only songs already on disk for `BLOCK_WAIT`. Do not add retries there: each request can make the block last longer.
- `instalar.ps1` and `actualizar.ps1` must stay UTF-8 with BOM and run on Windows PowerShell 5.1.
- `actualizar.cmd` installs whatever is on `main`: everything pushed there reaches the users. It never deletes files that a new version drops.
- Always pass `encoding='utf-8'` when reading or writing text: Windows defaults to another one.
- Run `ytm --prueba` after every change. Test playback with fake `ffplay` and `yt-dlp` programs first in `PATH`, so nothing sounds.
