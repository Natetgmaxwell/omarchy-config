-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

local airplay_audio = os.getenv("HOME") ..
  "/.config/omarchy/plugins/io.github.kylekincer.airplay-audio/bin/omarchy-airplay-multiroom"

hl.unbind("XF86AudioRaiseVolume")
hl.unbind("XF86AudioLowerVolume")
hl.unbind("XF86AudioMute")
hl.unbind("ALT + XF86AudioRaiseVolume")
hl.unbind("ALT + XF86AudioLowerVolume")

o.bind("XF86AudioRaiseVolume", "Volume up", airplay_audio .. " volume-action raise", { locked = true, repeating = true })
o.bind("XF86AudioLowerVolume", "Volume down", airplay_audio .. " volume-action lower", { locked = true, repeating = true })
o.bind("XF86AudioMute", "Mute", airplay_audio .. " volume-action mute-toggle", { locked = true })
o.bind("ALT + XF86AudioRaiseVolume", "Volume up precise", airplay_audio .. " volume-action +1", { locked = true, repeating = true })
o.bind("ALT + XF86AudioLowerVolume", "Volume down precise", airplay_audio .. " volume-action -1", { locked = true, repeating = true })

-- Right Option is evdev 100 (KEY_RIGHTALT), XKB code 108.
o.bind("ALT + code:108", "Dictate (tap to start/stop)", "superwhisper record", { release = true })

-- flea --default: begin. Written by `flea --default`; `flea --default off` removes the block whole.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", { launch = 'flea --gui' })
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { launch = 'flea --gui "$(omarchy-cmd-terminal-cwd)"' })
-- flea --default: end.

-- flea --picker: begin. Written by `flea --picker`; `flea --picker off` removes the block whole.
o.window("com.thisisgm.flea.picker", { tag = "+floating-window" })
-- flea --picker: end.

-- Hermes Light (remote gateway client)
o.bind("SUPER + SHIFT + H", "Hermes", { launch = "hermes-desktop" })

-- ── macOS muscle memory ─────────────────────────────────────────────
-- Cmd+Tab cycles windows (was: next workspace). Workspace cycling moves to
-- Cmd+Ctrl+Tab, and the former-workspace jump to Cmd+Ctrl+Alt+Tab.
o.rebind("SUPER + TAB", "Next window", hl.dsp.window.cycle_next())
o.rebind("SUPER + SHIFT + TAB", "Previous window", hl.dsp.window.cycle_next({ next = false }))
o.rebind("SUPER + CTRL + TAB", "Next workspace", hl.dsp.focus({ workspace = "m+1" }))
o.bind("SUPER + CTRL + SHIFT + TAB", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }))
o.bind("SUPER + CTRL + ALT + TAB", "Former workspace", hl.dsp.focus({ workspace = "previous_per_monitor" }))

-- Cmd+Shift+3/4/5 screenshots, kept on Ctrl+Shift so window-to-workspace
-- (Cmd+Shift+3/4/5) stays untouched.
o.bind("SUPER + CTRL + SHIFT + code:12", "Screenshot (full screen)", "omarchy-capture-screenshot fullscreen")
o.bind("SUPER + CTRL + SHIFT + code:13", "Screenshot (region)", "omarchy-capture-screenshot region")
o.bind("SUPER + CTRL + SHIFT + code:14", "Screenshot & recording options", { menu = "capture" })

-- Cmd+, opens Settings (was: notification actions).
o.rebind("SUPER + comma", "Settings", { menu = "setup" })

-- ── macOS text navigation ───────────────────────────────────────────
-- macOS Cmd+Left/Right jumps to the line edge, Cmd+Up/Down to the document
-- edge, and adding Shift selects. Linux apps use Home/End (and Ctrl+Home/End
-- for the document), so send those to the focused surface. Cmd+Arrow itself
-- keeps focusing windows; text navigation lives on Cmd+Alt+Arrow.
local function send_keys_once(mods, key)
  hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "down" }))

  hl.timer(function()
    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "up" }))
  end, { timeout = 50, type = "oneshot" })
end

o.rebind("SUPER + ALT + LEFT", "Line start (Mac Cmd+Left)", function() send_keys_once("", "Home") end)
o.rebind("SUPER + ALT + RIGHT", "Line end (Mac Cmd+Right)", function() send_keys_once("", "End") end)
o.rebind("SUPER + ALT + UP", "Document start (Mac Cmd+Up)", function() send_keys_once("CTRL", "Home") end)
o.rebind("SUPER + ALT + DOWN", "Document end (Mac Cmd+Down)", function() send_keys_once("CTRL", "End") end)
o.rebind("SUPER + SHIFT + ALT + LEFT", "Select to line start (Mac Cmd+Shift+Left)", function() send_keys_once("SHIFT", "Home") end)
o.rebind("SUPER + SHIFT + ALT + RIGHT", "Select to line end (Mac Cmd+Shift+Right)", function() send_keys_once("SHIFT", "End") end)
o.rebind("SUPER + SHIFT + ALT + UP", "Select to document start (Mac Cmd+Shift+Up)", function() send_keys_once("CTRL SHIFT", "Home") end)
o.rebind("SUPER + SHIFT + ALT + DOWN", "Select to document end (Mac Cmd+Shift+Down)", function() send_keys_once("CTRL SHIFT", "End") end)

-- Cmd+Shift+Alt+Arrow used to move the workspace between monitors; keep that
-- on Cmd+Ctrl+Alt+Arrow so the selection shortcuts above don't lose it.
o.bind("SUPER + CTRL + ALT + LEFT", "Move workspace to left monitor", o.workspaces.move_to_monitor("l"))
o.bind("SUPER + CTRL + ALT + RIGHT", "Move workspace to right monitor", o.workspaces.move_to_monitor("r"))
o.bind("SUPER + CTRL + ALT + UP", "Move workspace to up monitor", o.workspaces.move_to_monitor("u"))
o.bind("SUPER + CTRL + ALT + DOWN", "Move workspace to down monitor", o.workspaces.move_to_monitor("d"))

-- ── X web app (Zen taskbar tab) ──────────────────────────────────────
-- Replace Omarchy's Chromium webapp bindings for X with the Zen Omarchy
-- Taskbar Tab launcher; focus the existing X window instead of duplicating it.
o.rebind("SUPER + SHIFT + X", "X", "/home/nateterrence/.local/bin/zen-x-app")
o.rebind("SUPER + SHIFT + ALT + X", "X Post", "/home/nateterrence/.local/bin/zen-x-app compose")
