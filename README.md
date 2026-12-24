<div align="center">

<img src=".github/assets/lisia-nora-logo.png" alt="Lisia Nora" width="160">

# UltraStar Deluxe

**The Lisia Nora build of [UltraStar Deluxe](https://github.com/UltraStar-Deluxe/USDX).** A portable Windows and Linux package with a launcher and a bridge that lets a queue server select, start and score songs.

[![Portable builds](https://github.com/Lisia-Nora/LisiaNora-USDX/actions/workflows/main.yml/badge.svg)](https://github.com/Lisia-Nora/LisiaNora-USDX/actions/workflows/main.yml)
[![License](https://img.shields.io/badge/license-GPL--2.0--or--later-blue.svg)](LICENSE)

[Download](#download) · [Linux](#linux) · [Running with Queue](WINDOWS.md) · [Windows build](DEVELOPMENT-WINDOWS.md) · [Queue protocol](QUEUE-BRIDGE.md) · [Upstream: about USDX](#1-about)

</div>

## Download

| Build | From | Link |
| --- | --- | --- |
| Stable | `main` | [Latest release](https://github.com/Lisia-Nora/LisiaNora-USDX/releases/latest) |
| Test | `develop` | [Develop build](https://github.com/Lisia-Nora/LisiaNora-USDX/releases/tag/develop-build) |

Every merge into `main` or `develop` publishes a new build. On Windows, unzip `LisiaNora-USDX-windows-x64.zip` and run `LisiaNora.exe`. On Linux, see [below](#linux). Each release lists in short what was added, changed and fixed since the last stable release, grouped by pull request branch: `feat/` = Added, `fix/` = Fixed, anything else = Changed.

## Linux

For x86-64 desktops; made for CachyOS and Arch. The game brings its own SDL, FFmpeg and other libraries, so system updates do not break it. Download `LisiaNora-USDX-linux-x64.zip`, then:

```bash
unzip LisiaNora-USDX-linux-x64.zip
cd LisiaNora-USDX
cp bridge.example.json bridge.json
```

Put the server address and token in `bridge.json`, your songs in `songs`, and start the game with `./LisiaNora`. `./LisiaNora --check` only tests the configuration and the server. `./ultrastardx` starts the game without the queue.

| File | Contents |
| --- | --- |
| `bridge.json` | Queue server address and token. |
| `config.ini` | Game settings. Add song folders as `SongDir1=/path` under `[Directories]`, using the real path, not a symbolic link. |
| `scores.db` | Scores. |
| `bridge.log` | Launcher and connection log. |

To update, close the game and unzip the new archive over the old folder. It contains none of the files above and no songs.

To build it yourself you need Docker and Node.js 24+:

```bash
(cd dists/linux && ./dockerenv.sh make build)
npm ci
npm run package:client
```

The archive lands in `artifacts/`.

## Upstream README

Official project website: https://usdx.eu/

### 1. About
UltraStar Deluxe (USDX) is a free and open source karaoke game. It allows up to six players to sing along with music using microphones in order to score points, depending on the pitch of the voice and the rhythm of singing.
UltraStar Deluxe is a fork of the original UltraStar (developed by corvus5).
Many features have been added like party mode, theme support and support for more audio and video formats.
The improved stability and code quality of USDX enabled ports to Linux and macOS.

### 2. Installation
Currently, the following installation channels are offered:
- installer (or portable version) for [the latest release](https://github.com/UltraStar-Deluxe/USDX/releases/latest)
- flatpak from [flathub](https://flathub.org/apps/eu.usdx.UltraStarDeluxe)
- Arch Linux [AUR](https://aur.archlinux.org/packages/ultrastardx-git)

### 3. Configuration
- To set additional song directories change your config.ini like this:
```ini
  [Directories]
  SongDir1=C:\Users\My\Music\MyUSDXSongs
  SongDir2=F:\EvenMoreUSDXSongs
  SongDir...=... (some more directories)
```
- To enable joypad support change config.ini `Joypad=Off` to `Joypad=On`
- To enable 2 or 3 player each on 2 screens, disable the full screen mode, extend your desktop horizontally and set the resolution to fill one screen. Then, in the config.ini set `Screens=2` and restart the game.
- The primary folder for songs on macOS is `$HOME/Music/UltraStar Deluxe`, which is created when UltraStar Deluxe is run for the first time.
- On macOS, by default the `config.ini` file is created in `$HOME/Library/Application Support/UltraStarDeluxe` when UltraStar Deluxe is run for the first time.
- When running in borderless fullscreen mode, the monitor it runs on can be configured by setting `Graphics.PositionX/Y` to an offset in pixels.
- If installed via the flatpak package, the primary song folder is `~/.var/app/eu.usdx.UltraStarDeluxe/.ultrastardx/songs/` and the config.ini is located in `~/.var/app/eu.usdx.UltraStarDeluxe/.ultrastardx/` by default. To configure additional song directories, they first need to be made accessible to the flatpak app using the command: `flatpak override eu.usdx.UltraStarDeluxe --filesystem=/your/new/songfolder` - Afterwards, the directory can be added to the config.ini file as usual.

### 4. Further documentation
The [documentation](https://usdx.eu/docs/) contains more information on:
* [Command-line parameters](https://usdx.eu/docs/command-line-parameters/)
* [Controls](https://usdx.eu/docs/controls/)
* [Customization](https://usdx.eu/docs/customization/)

### 5. Compiling
The game has an Autotools-based buildsystem and can be compiled by running `./autogen.sh && ./configure [--enable-debug] && make`. The executable will be `game/ultrastardx[.exe]`.

For extended information, dependencies, OS-specific notes and configure flags, see [COMPILING.md](COMPILING.md).

### 6. Making a release
See [RELEASING.md](RELEASING.md)

Other useful documents for maintainers: [pipeline info](PIPELINE.md).
