# omarchy-config

**My personal [Omarchy](https://omarchy.org) 4.x setup** — the Hyprland and Omarchy preferences I run every day, the shell plugins I use, and a low-latency AirPlay bridge that turns the HomePod mini in my office into a normal system audio output.

This lives on one machine: an Apple Silicon laptop driving a 3440×1440 ultrawide and its built-in panel, on a plain home network (`192.168.1.0/24`). It is a restore source and a reference, not a drop-in universal config — the monitor layout, paths and HomePod details are specific to this desk.

## The short version

I let Omarchy drive Hyprland and only override what I actually want to change. The files under `home/.config/hypr/` cover the keyboard and mouse feel: tap-to-click and natural scrolling on the trackpad, a flat acceleration curve for the MX Master 3, media keys routed to the AirPlay panel, and Right Option held for dictation. `looknfeel.lua` adds dim-inactive windows and proportional blur, and monitor handling is handed to **hyprmoncfg** so the ultrawide comes back at 3440×1440@100 on its own.

The bar is the stock Omarchy shell with my layout: workspaces on the left, clock and status indicators in the middle, and the things I actually look at on the right — AirPods, AirPlay Audio, Apple Music, Radio Atlas, Flux, Tailscale, OmaControl, Battery Care and friends. The lock screen is a customised copy of the Ring design, the theme is **Sumi** with one tweak (a flat, dark bar background), and OpenCode is the default Omarchy agent. The plugins I use are listed in `plugins/plugins.txt`; one of them — my `nateterrence.workspaces` widget — lives right here in the repo.

And then there is the HomePod.

## The HomePod bridge

A HomePod speaks AirPlay 2, and on macOS you can just pick it from the sound menu. I wanted the same thing on Linux.

PipeWire 1.6 does ship its own AirPlay (RAOP) sink, and it connects to this HomePod — which then accepts the session and plays silence. So instead a small daemon, `airplay-office-bridge`, sits between a virtual PipeWire sink and the HomePod and speaks native AirPlay 2 to it. In the AirPlay Audio panel it appears as **Office (AirPlay 2)**; select it, or make it the default sink, and any app plays there like on any other output.

Three details make it feel close to macOS:

- **It starts on an event, not a timer.** The bridge watches PipeWire with `pactl subscribe` and keeps the AirPlay session warm for five minutes after audio stops. Replaying after a pause costs only the receiver queue, not a fresh ~1.3 s handshake.
- **The volume slider is the HomePod's own volume.** The virtual sink runs at unity so nothing is attenuated twice, and the media keys drive the same path.
- **It recovers on its own.** If a connect fails it asks mDNS where the HomePod went, so a DHCP change doesn't break it.

With the queue set to 250 ms, audio reaches the speaker about 350–400 ms after the app emits it (macOS AirPlay is closer to 2 s). 150 ms tested clean for a while but dropped now and then on WiFi RTT spikes, so 250 ms is the default and the knob is right there in `bridge.conf`.

The CLI that does the actual AirPlay 2 protocol work, `cliairplay`, is not included in this repo. Everything else — the daemon, the PipeWire config, the systemd unit and `bridge.conf` — is.

## Layout

```
home/     mirrors $HOME — copied over your config by install.sh
  .config/hypr/                 Hyprland overrides (bindings, input, look'n'feel, monitors)
  .config/omarchy/              Omarchy shell state, hooks, branding, lock designs, plugin state
  .config/pipewire/pipewire.conf.d/   AirPlay discovery filter + virtual HomePod sink
  .config/airplay-office/       HomePod bridge config (host, latency, idle, volume)
  .config/systemd/user/         airplay-office-bridge, bt-reconnect, voxtype units + drop-ins
  .local/bin/                   bridge, Bluetooth helpers, safe-update, voxtype hooks
themes/sumi/shell.toml          local override on top of the Sumi theme
plugins/
  plugins.txt                   third-party plugins: id + git URL
  local/nateterrence.workspaces/  my custom bar workspace widget
  typecraft.omacast.patch       local fix for omacast on monitor layout changes
install.sh                      copies everything into place, installs plugins/theme, enables services
```

## Restore

```sh
git clone https://github.com/Natetgmaxwell/omarchy-config.git
cd omarchy-config
./install.sh --dry-run   # see what will be written
./install.sh
```

`install.sh` copies `home/` over `$HOME`, installs the local and third-party plugins, applies the omacast patch, installs the Sumi theme with its local override, restarts audio, and enables the user services. It overwrites existing files, so back up first.

Not included, install separately if you want them: `cliairplay` (the bridge dependency), the voxtype and librepods binaries, the TLauncher scripts (they live in [tlauncher-omarchy](https://github.com/Natetgmaxwell/tlauncher-omarchy)), and the app-provided plugins `flux` and `superwhisper.panel`.

---

## Reference

### `~/.config/hypr`

| File | What is custom |
|---|---|
| `hyprland.lua` | Loads `hypr/omacast`, `hypr/omacontrol`, and `hyprmoncfg-monitors.lua` last so monitor rules win; otherwise stock |
| `bindings.lua` | Media keys (`XF86Audio*`, `ALT+`) → `omarchy-airplay-multiroom` with per-room volume; Right Option → `superwhisper record`; `SUPER+SHIFT+F` → flea; `SUPER+ALT+SHIFT+F` → flea in cwd; flea picker floating rule |
| `input.lua` | Tap-to-click on `apple-spi-trackpad`; natural scroll on the trackpad, traditional on mice; MX Master 3 on a flat accel curve; K855 Alt/Super swap lives in a udev hwdb rule (see comment) |
| `looknfeel.lua` | Omaland-managed block: `dim_inactive`, `dim_strength 0.15`, proportional blur, dwindle `smart_split` |
| `monitors.lua` | Leftover `eDP-1` / scale 1.6 rules |
| `hyprmoncfg-monitors.lua` | Generated by hyprmoncfg: Samsung C34H89x at 3440x1440@99.98, Apple laptop panel disabled, `SUPER+/-` scale rebound to hyprmoncfg |
| `omacast.lua` | `SUPER+SPACE` → omacast launcher, blur behind it, `omacast` submap |
| `omacontrol.lua` | Generated by OmaControl: blur + shadow enabled |
| `autostart.lua` | `o.launch_on_start("hyprsunset")` |
| `hyprsunset.conf` | Night-light schedule generated by the Night Light widget: on 19:00, off 07:00, 2000 K, 60 s fade |
| `xdph.conf`, `.luarc.json` | Stock portal config and Lua language-server stubs |

### `~/.config/omarchy`

| File | Contents |
|---|---|
| `shell.json` | The bar: workspaces on the left; clock, indicators and night light in the centre; elsewhen world clock, weather, menu, system update, tray, OmaControl, Blip, Radio Atlas, keyboard layout, AirPods, Flux, Apple Music, Tailscale, hyprmoncfg, agents, Bluetooth, network, AirPlay Audio and Battery Care on the right; Superwhisper tray; idle lock 300 s / screensaver 150 s; `omarchy.lock` disabled |
| `shell.toml` | Base font size 12 |
| `keystroke.json` | Keystroke settings: AI provider `claude`, coffee mode on |
| `lock-explorer.json`, `lock-designs/` | Lock screen uses a customized Ring copy (`my-ring`); `Classic.qml` is also customized |
| `branding/` | Custom `about.txt` and `screensaver.txt` |
| `defaults/agent` | `opencode` |
| `hooks/post-update.d/` | `install-voxtype.hook` offers dictation; `setup-agent.hook` invites you to pick an agent; `setup-fingerprint.hook` offers fingerprint setup |
| `hooks/theme-set.d/10-owe-sync` | Pings `owed` to refresh wallpaper/theme state |

The theme lives at `~/.config/omarchy/themes/sumi`, installed from [HANCORE-linux/omarchy-sumi-theme](https://github.com/HANCORE-linux/omarchy-sumi-theme); the only local change is `themes/sumi/shell.toml` (bar background `#101415`, alpha 1.0), kept in this repo. Runtime backups (`*.bak.*`) and `omacontrol.json` (news-read state etc.) are deliberately not tracked.

### HomePod bridge files

```
apps ─▶ null sink "raop_sink.Office.bridge" ─▶ parec ─▶ cliairplay ─▶ HomePod
             (100% unity)                    (30 ms)    AirPlay 2,       192.168.1.140:7000
                                                        native AP2,
                                                        transient HAP pair,
                                                        PTP-follows receiver
```

| File | Purpose |
|---|---|
| `home/.local/bin/airplay-office-bridge` | The bridge daemon (bash). Event-driven start via `pactl subscribe`; keeps the session warm; mirrors sink volume to the HomePod; rediscovers it over mDNS on failure |
| `home/.config/pipewire/pipewire.conf.d/50-omarchy-airplay-audio.conf` | Enables AirPlay discovery but skips `192.168.1.140` (so no silent duplicate sink) |
| `home/.config/pipewire/pipewire.conf.d/60-airplay-office-bridge.conf` | The `raop_sink.Office.bridge` null sink, 44.1 kHz stereo, `monitor.channel-volumes = false`, `node.latency = 512/44100` |
| `home/.config/airplay-office/bridge.conf` | Room name, host, port, sink name, fallback volume, DACP IDs, TXT record, and the `LATENCY_MS` / `IDLE_SECONDS` / `VOLUME_SYNC` knobs |
| `home/.config/systemd/user/airplay-office-bridge.service` | User unit, starts at login, restarts on failure |
| `~/.local/bin/cliairplay` | **Not in this repo** — AirPlay 2 CLI (v0.5.9, aarch64) the bridge drives |

**Behaviour**

- Starts the session as soon as the sink gets a stream (or becomes the default/grouped sink), not on a poll
- `IDLE_SECONDS=300` keeps the session warm; replay after a pause skips the handshake and costs only the queue depth
- `LATENCY_MS=250` is the receiver queue depth (150 ms tested clean for 25 s, but dropped on WiFi RTT spikes up to ~130 ms)
- `VOLUME_SYNC=1` sends `ACTION=VOLUME` over the command pipe; changes made on the HomePod itself (Siri, Home app) are not synced back
- Log: `~/.local/state/airplay-office/bridge.log`

**Operating it**

```sh
pactl set-default-sink raop_sink.Office.bridge   # or pick "Office (AirPlay 2)" in the AirPlay Audio bar panel
systemctl --user restart airplay-office-bridge   # after editing bridge.conf
journalctl --user -u airplay-office-bridge -f   # service status
```

If it ever crackles, raise `LATENCY_MS` in `bridge.conf` (250 → 300) and restart the unit.

### Plugins

- **Third-party** (`plugins/plugins.txt`): AirPlay Audio, AirPods, Apple Music, Battery Care, Blip, Lock Screen Explorer, Night Light, OmaControl, Omarchy Key Promoter, Radio Atlas, hyprmoncfg, omacast, and Spaces (installed, disabled).
- **App-provided, not installed from git**: `flux` (ships with fluxd) and `superwhisper.panel` (`/opt/superwhisper` symlink).
- **Local**: `nateterrence.workspaces` — a copy of Omarchy's workspace widget (`omarchy.workspaces`) with monochrome app glyphs, in `plugins/local/nateterrence.workspaces/`.
- **Local patch**: `plugins/typecraft.omacast.patch` keeps the omacast launcher on the focused screen after a monitor unplug/reconfigure; `install.sh` applies it when the plugin is a git checkout and the patch is not already in.

Stock Omarchy plugins left enabled are whatever `shell.json` lists; stock ones disabled are `active-window`, `audio`, `camera`, `monitor`, `dropbox`, `lock`, `media`, `microphone`, `power`, `spacer`, `workspaces`.

### Other scripts in `~/.local/bin`

| Script | What it does |
|---|---|
| `bt-reconnect` | Reconnects trusted Bluetooth HID devices (Logitech Easy-Switch style) that drop their link; runs as `bt-reconnect.service` |
| `pair-airpods` | Puts AirPods into pairing with BlueZ (scans classic BR/EDR, pauses librepods while doing it) |
| `omarchy-safe-update` | Detached `omarchy update -y` runner with start/status/wait/log and a log-volume cap |
| `omarchy-chromium-open-in-browser-host` | Native-messaging host that opens Chromium links in the default browser |
| `voxtype-learn`, `voxtype-learn-hook`, `voxtype-dict`, `voxtype-clean-hook` | Dictation learning loop, custom-vocabulary helper, and an Ollama post-processing hook |

**Services** (`home/.config/systemd/user`): `airplay-office-bridge.service`, `bt-reconnect.service`, `voxtype.service`, `voxtype-learn.service` (+ `debug.conf` drop-in), and `owed.service.d/priority.conf`, which keeps the animated wallpaper from starving input.
