# omarchy-config

This repository contains my personal [Omarchy](https://omarchy.org) setup. It holds the settings I change, the shell plugins I use, a few small helper scripts, and an AirPlay bridge for a HomePod mini.

The setup belongs to one laptop on one desk. Do not copy it as it is. Use it as a base, and let your AI agent adapt it to your machine.

![My desktop on the Sumi theme: a dark wallpaper with the Omarchy bar at the top](docs/images/desktop.webp)

## Start here

### Give this repository to your agent

Copy the prompt below. Paste it to your AI agent of choice, such as OpenCode, Claude Code, or Codex.

```text
I want to adapt the Omarchy setup in https://github.com/Natetgmaxwell/omarchy-config to my machine.

1. Read README.md and REFERENCE.md in that repository.
2. Check my machine: monitors, audio devices, network, shell, and installed plugins.
3. Compare my machine with the repository. List each part that fits and each part that does not.
4. List the values I must supply, such as monitor names, HomePod address, and key choices.
5. Propose a plan. Wait for my approval before you change a file.
6. Back up each file before you change it. Use Omarchy commands for themes, plugins, and audio.
```

### Or take only some parts

You do not need the full setup. Pick the parts that help you. Then tell your agent which parts to adapt and which parts to leave alone.

### Or install the full setup directly

If you want the full setup on a matching machine, run the install script.

1. Clone this repository.
2. Run `./install.sh --dry-run`. Read the list of files.
3. Run `./install.sh`.

The script replaces files in your home folder. Back up your current files first. See [REFERENCE.md](REFERENCE.md) for the file list.

## What the setup contains

### Desktop and input

- Media keys for AirPlay and dictation
- Tap-to-click and natural scroll on the laptop trackpad
- A flat mouse curve
- Dimmed inactive windows and proportional blur
- Monitor recall when a screen connects

### Shell and look

- A personal bar layout
- A custom lock screen, based on the Ring design from [Lock Screen Explorer](https://github.com/SirJul1337/omarchy-lock-explorer)
- Custom welcome and screensaver text
- OpenCode as the default AI agent

![The bar in three parts: workspaces, clock and status, and the tray](docs/images/bar.webp)

### Themes

- **Mine, installed from git**: [Sumi](https://github.com/HANCORE-linux/omarchy-sumi-theme) — active. My only local change is `themes/sumi/shell.toml` in this repo (bar background `#101415`, alpha 1.0).
- **Bundled with Omarchy** (installed on this machine): [Catppuccin](https://github.com/omacom/omarchy/tree/quattro/themes/catppuccin), [Catppuccin Latte](https://github.com/omacom/omarchy/tree/quattro/themes/catppuccin-latte), [Ethereal](https://github.com/omacom/omarchy/tree/quattro/themes/ethereal), [Everforest](https://github.com/omacom/omarchy/tree/quattro/themes/everforest), [Flexoki Light](https://github.com/omacom/omarchy/tree/quattro/themes/flexoki-light), [Gruvbox](https://github.com/omacom/omarchy/tree/quattro/themes/gruvbox), [Hackerman](https://github.com/omacom/omarchy/tree/quattro/themes/hackerman), [Jade Horse](https://github.com/omacom/omarchy/tree/quattro/themes/jade-horse), [Kanagawa](https://github.com/omacom/omarchy/tree/quattro/themes/kanagawa), [Last Horizon](https://github.com/omacom/omarchy/tree/quattro/themes/last-horizon), [Lumon](https://github.com/omacom/omarchy/tree/quattro/themes/lumon), [Lupine](https://github.com/omacom/omarchy/tree/quattro/themes/lupine), [Matte Black](https://github.com/omacom/omarchy/tree/quattro/themes/matte-black), [Miasma](https://github.com/omacom/omarchy/tree/quattro/themes/miasma), [Nord](https://github.com/omacom/omarchy/tree/quattro/themes/nord), [Retro 82](https://github.com/omacom/omarchy/tree/quattro/themes/retro-82), [Ristretto](https://github.com/omacom/omarchy/tree/quattro/themes/ristretto), [Rose Pine](https://github.com/omacom/omarchy/tree/quattro/themes/rose-pine), [Solitude](https://github.com/omacom/omarchy/tree/quattro/themes/solitude), [Starship](https://github.com/omacom/omarchy/tree/quattro/themes/starship), [Tokyo Night](https://github.com/omacom/omarchy/tree/quattro/themes/tokyo-night), [Vantablack](https://github.com/omacom/omarchy/tree/quattro/themes/vantablack), and [White](https://github.com/omacom/omarchy/tree/quattro/themes/white).

[![Sumi theme preview](docs/images/sumi.webp)](https://github.com/HANCORE-linux/omarchy-sumi-theme)

### HomePod AirPlay bridge

- Turns an office HomePod mini into a normal audio output
- Starts on demand and stays ready for five minutes
- Keeps the HomePod volume and the system volume in step
- Finds the HomePod again if its address changes

![The audio panel with Office (AirPlay 2) selected. Other speakers in the list are blurred.](docs/images/airplay-panel.webp)

![How audio reaches the HomePod: any app plays to the Office (AirPlay 2) output, the bridge sends it to the HomePod mini](docs/images/bridge.webp)

### Plugins I use

- **Enabled**
  - [AirPlay Audio](https://github.com/KyleKincer/omarchy-airplay-audio) — play to AirPlay speakers from the audio panel, with per-room volume
  - [AirPods](https://github.com/thisisgm/omarchy-pods) — per-pod and case battery, listening modes, and noise control
  - [Apple Music](https://github.com/Natetgmaxwell/omarchy-apple-music) — my fork of [melonamin's](https://github.com/melonamin/omarchy-apple-music) dropdown with queue, spectrum, and mini-player
  - [Battery Care](https://github.com/Dandiccf/omarchy-plugin-battery-care) — charge limit, battery health, power profiles, and temporary full charge
  - [Blip](https://github.com/nixfred/blip) — iMessage in the bar through a Mac
  - [Flux](https://github.com/bjarneo/flux) — clipboard, files, notifications, and media with your phone; the plugin ships with the app
  - [hyprmoncfg](https://github.com/crmne/omarchy-hyprmoncfg) — saves monitor layouts and brings them back when a screen connects
  - [Lock Screen Explorer](https://github.com/SirJul1337/omarchy-lock-explorer) — lock screen designs, a picker, and a designer
  - [Night Light](https://github.com/jeremylanger/omarchy-nightlight) — night light switch and schedule for hyprsunset
  - [OmaControl](https://github.com/twiking/omacontrol) — one window for Omarchy settings
  - [Omarchy Key Promoter](https://github.com/ForrestKnight/omarchy-key-promoter) — shows the shortcut when you reach for the menu instead
  - [omacast](https://github.com/nchudleigh/oma-cast) — a launcher; my [local patch](plugins/typecraft.omacast.patch) keeps it on the focused screen
  - [Radio Atlas](https://github.com/AksharP5/omarchy-radio-atlas) — live radio on a globe
  - [Superwhisper](https://superwhisper.com) — dictation status and history in the bar; the plugin ships with the app
  - [My Workspaces](plugins/local/nateterrence.workspaces) — my local workspaces widget with monochrome app glyphs (in this repo)
- **Installed but off**
  - [Spaces](https://github.com/tornikegomareli/omarchy-spaces) — workspace switcher that shows the apps on each workspace

Install URLs for all third-party plugins are in [`plugins/plugins.txt`](plugins/plugins.txt).

### Helpers

- Reconnect for Bluetooth mice and keyboards that drop their link
- A pairing helper for AirPods
- A dictation learning loop and cleanup hook
- A safe update runner

## Parts that are not in this repository

Some pieces depend on your hardware or on separate applications. Install them yourself.

- `cliairplay`: the AirPlay tool that the HomePod bridge uses.
- The voxtype and librepods programs.
- The Flux and Superwhisper applications. Their plugins come with the applications.
- The wallpapers of the Sumi theme. Omarchy installs them with the theme.

## Where to find details

[REFERENCE.md](REFERENCE.md) lists every file, every value, and the commands to run a part by hand. It is written for agents and for people who want the exact settings.
