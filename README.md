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
- A custom lock screen
- The Sumi theme with a darker bar
- Custom welcome and screensaver text
- OpenCode as the default AI agent

![The bar in three parts: workspaces on the left, the clock and status icons in the middle, and the tray on the right](docs/images/bar.webp)

### Plugins

- 13 third-party plugins, listed with links
- One local workspaces widget with app icons
- A small fix for the omacast launcher

### HomePod AirPlay bridge

- Turns an office HomePod mini into a normal audio output
- Starts on demand and stays ready for five minutes
- Keeps the HomePod volume and the system volume in step
- Finds the HomePod again if its address changes

<img src="docs/images/airplay-panel.webp" width="300" alt="The audio panel with Office (AirPlay 2) selected. Other speakers in the list are blurred.">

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
