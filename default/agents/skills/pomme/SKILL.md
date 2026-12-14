---
name: pomme
description: >
  REQUIRED for end-user customization of an pomme desktop, and when editing ANY file in ~/.config/
  (hypr, pomme, alacritty, foot, kitty, ghostty). Triggers: Hyprland, keybindings, monitors, window
  rules, gaps, borders, blur, opacity, animations, workspaces, the bar, dock and widgets, themes, fonts,
  backgrounds, terminal config, default apps (browser, terminal, editor), web apps, installing software,
  environment variables, keyboard layouts, language, power profiles, night light, idle, lock screen,
  screenshots, screen recording, reminders, and user-facing pomme commands. Not for pomme source
  development. Making a new theme or shell plugin follows pomme-make-theme or
  pomme-make-plugin instead.
---

# pomme Skill

Manage pomme systems: **Fedora** with Hyprland and the Omarchy 4 desktop (Quickshell shell, themes, `pomme-*` commands), installed with `dnf` instead of pacman. The user speaks Brazilian Portuguese: answer in pt-BR.

This skill is for end-user customization on installed systems.
It is not for contributing to pomme source code.

## Topic Guides

Deeper instructions for common areas live next to this file. Read the
matching guide before starting:

- [`hyprland.md`](hyprland.md) - keybindings, monitors, window look and feel, keyboard and touchpad, window rules
- [`shell.md`](shell.md) - the pomme shell: bar layout, dock, built-in widgets, idle behavior
- [`theming.md`](theming.md) - switching and tweaking themes, backgrounds, fonts, icons, and the boot screen
- [`apps.md`](apps.md) - default apps, web app and TUI launchers, installing and removing software
- [`system.md`](system.md) - environment variables, toggles, language, power, network, audio, security, updates
- [`hooks.md`](hooks.md) - automation hooks that run on system events
- [`capture.md`](capture.md) - screenshots, screen recordings, OCR and QR capture, and file sharing

Making something new has a skill of its own: `pomme-make-theme` and `pomme-make-plugin`.

Some commands named in these guides come from Omarchy and were not carried over to pomme. Before relying on one, check it exists: `ls ~/.local/share/pomme/bin | grep <name>` or `pomme commands --all`.

## Critical Safety Rules

For privileged commands, follow the Privilege Escalation rules below: `sudo` when a terminal is available for the password prompt, `pkexec` with a reason for its dialog when it is not. Do not wrap commands that already manage privilege elevation themselves.

**For end-user customization tasks, NEVER modify anything in `~/.local/share/pomme/`** - but READING is safe and encouraged.

This directory is the pomme git checkout. Local changes there are lost or
conflict on the next `git pull`; customize through `~/.config/` instead.

```
~/.local/share/pomme/     # READ-ONLY - NEVER EDIT (reading is OK)
├── bin/                    # Command source (packaged binaries are on PATH)
├── config/                 # Default config templates
├── themes/                 # Stock themes
├── default/                # System defaults
├── shell/                  # pomme shell source and defaults
├── migrations/             # Update migrations
└── install/                # Installation scripts
```

**Reading `~/.local/share/pomme/` is SAFE and useful** - do it freely to:
- Understand how pomme commands work: `pomme theme set --help` or `cat $(which pomme-theme-set)`
- See default configs before customizing: `cat "$POMME_PATH/config/pomme/shell.json"`
- Check stock theme files to copy for customization
- Reference default hyprland settings: `cat ~/.local/share/pomme/default/hypr/*`

**Always use these safe locations instead:**
- `~/.config/` - User configuration (safe to edit)
- `~/.config/pomme/themes/<custom-name>/` - Custom themes
- `~/.config/pomme/hooks/` - Custom automation hooks

If the request is to develop pomme itself, this skill is out of scope. Follow repository development instructions instead of this skill.

## Privilege Escalation

For an interactive script or command run in a visible terminal, use `sudo` for
privileged work. pomme may grant passwordless `sudo` access to particular
commands, and the terminal is the appropriate place to request a password
when one is needed.

Use `pkexec` only when the caller cannot interact with a terminal or cannot
enter a password there, such as a command launched by an agent or a graphical
background process. Do not replace `sudo` with `pkexec` merely because a
command changes system state.

When you run `pkexec` yourself, give the password dialog a reason. Without one, the dialog shows who is asking (when it can tell) and the command, shortened once the command gets long. That tells the person what will run, but not why. Set the reason directly before `pkexec`, in the same shell command, using one array for both:

```bash
cmd=(install -d -m 0755 /etc/myapp)
pomme-shell -q pomme.polkit expect "${cmd[*]}" "Claude needs a system configuration directory for MyApp"
pkexec "${cmd[@]}"
```

The reason appears only on a prompt whose command line matches the one you gave it. That is the command after `pkexec`, with each argument joined by single spaces. A bare program name also matches the full path pkexec finds for it. Keep `pkexec`'s own options out of the array (`pkexec --user postgres "${cmd[@]}"`), because they are not part of the command line. The array keeps the two in step. Typing the command twice may not match, because globs, `$` and quoting expand differently inside a string. If they don't match, nothing fails: the dialog just has no reason. The reason replaces the line that names who is asking, and it is shown on a single line, so name yourself and keep it short. Your command still appears on its own line beneath the reason, so don't repeat it. A reason is used once, by the next matching prompt within a minute, and only the latest one is kept. Give each `pkexec` its own reason, and run them one at a time.

## System Architecture

pomme is built on:

| Component | Purpose | Config Location |
|-----------|---------|-----------------|
| **Fedora** (dnf, RPM Fusion, COPR, Flathub) | Base OS | `/etc/`, `~/.config/` |
| **Hyprland** | Wayland compositor/WM | `~/.config/hypr/` |
| **pomme shell** | Bar, dock, notifications, panels, OSD (Quickshell) | `~/.config/pomme/shell.json` |
| **Launcher/menus** | Quickshell menu | `~/.config/pomme/extensions/pomme-menu.jsonc` |
| **foot** (default), Alacritty, Kitty, Ghostty | Terminals | `~/.config/<terminal>/` |
| **UWSM** | Session and its environment | `~/.config/uwsm/env` |

The default apps are foot, Google Chrome, Plain (editor), Folio (files), and Omaview (images, video, music); [`apps.md`](apps.md) has the full list and how to change each.

## Command Discovery

pomme ships a single `pomme` CLI that dispatches to all `pomme-*` binaries via `pomme <group> <action>`. Always prefer this form — it is self-documenting and stable. The underlying `pomme-*` binaries still exist on `PATH` and remain safe to read for source. The one exception is diagnostics: run `pomme-debug --no-sudo --print` directly. On a package install it lives outside the directory the `pomme` router searches, so `pomme debug` can fail there with "Unknown pomme command".

```bash
# List every documented command and its summary (--all includes hidden commands)
pomme commands

# Show the commands inside a group
pomme theme --help
pomme refresh --help
pomme restart --help

# Show help for a specific command (does not execute it)
pomme theme set --help

# Machine-readable listing (binary, route, summary, args, aliases)
pomme commands --json

# Read a command's source to understand it
cat $(which pomme-theme-set)
```

### Command Groups

Run `pomme --help` for the full list. The most common groups:

| Group | Purpose | Example |
|-------|---------|---------|
| `pomme default` | Default browser, terminal, editor, dictation, agent | `pomme default browser firefox` |
| `pomme refresh` | Reset config to defaults (backs up first) | `pomme refresh shell` |
| `pomme restart` | Restart a service/app | `pomme restart shell` |
| `pomme toggle` | Toggle feature on/off | `pomme toggle idle` |
| `pomme theme` | Theme and background | `pomme theme set <name>` |
| `pomme font` / `icons` | Monospace font, app icon set | `pomme font set <name>` |
| `pomme bar` / `dock` | Bar and dock layout | `pomme bar position bottom` |
| `pomme hyprland` | Windows, monitors, layouts | `pomme hyprland monitor scaling --monitor DP-1 1.5` |
| `pomme display` | Text scaling everywhere | `pomme display text size 14` |
| `pomme device` | Touchpad, touchscreen, keyboard top row | `pomme device touchpad off` |
| `pomme plugin` | Manage/clone shell plugins | `pomme plugin clone pomme.clock` |
| `pomme hook` | Install automation hooks | `pomme hook install theme-set <script>` |
| `pomme install` / `remove` | Curated software installers | `pomme install browser firefox` |
| `pomme pkg` | Package management | `pomme pkg add <pkg>` |
| `pomme webapp` / `tui` | Launchers for web apps and terminal apps | `pomme webapp install` |
| `pomme launch` | Launch apps | `pomme launch browser` |
| `pomme capture` | Screenshots, recordings, OCR, QR | `pomme capture screenshot` |
| `pomme language` / `region` | Display language, date and number formats | `pomme language da` |
| `pomme powerprofiles` | Power profile per power source | `pomme powerprofiles set battery power-saver` |
| `pomme setup` | Interactive setup wizards | `pomme setup hostname` |
| `pomme security` | Passwords, login, sudo, remote access, and Secure Boot | `pomme security fingerprint` |
| `pomme agent` | Coding agents, accounts, local models | `pomme agent account list` |
| `pomme reminder` | Desktop notification reminders | `pomme reminder 15 "Pickup Jack"` |
| `pomme update system` / `snapshot` | System updates and snapshots | `pomme update system` |

## Configuration Locations

Hyprland config lives in `~/.config/hypr/` — see [`hyprland.md`](hyprland.md).
The pomme shell (bar, notifications, plugins, idle) is configured in
`~/.config/pomme/shell.json` — see [`shell.md`](shell.md).

### Terminals

```
~/.config/alacritty/alacritty.toml
~/.config/foot/foot.ini
~/.config/kitty/kitty.conf
~/.config/ghostty/config
```

**Command:** `pomme restart terminal`

### Other Configs

| App | Location |
|-----|----------|
| btop | `~/.config/btop/btop.conf` |
| fastfetch | `/etc/fastfetch/config.jsonc` default; `~/.config/fastfetch/config.jsonc` user override |
| lazygit | `~/.config/lazygit/config.yml` |
| starship | `~/.config/starship.toml` |
| git | `~/.config/git/config` (name and email: `pomme setup git`) |
| tmux | `~/.config/tmux/tmux.conf` (`pomme restart tmux`) |
| Shell aliases and exports | `~/.bashrc` |
| Desktop environment variables | `~/.config/uwsm/env` (see [`system.md`](system.md)) |
| Which app opens a file type | `~/.config/mimeapps.list` (see [`apps.md`](apps.md)) |

## Safe Customization Patterns

### Edit User Config Directly

For simple changes, edit files in `~/.config/`:

```bash
# 1. Read current config
cat ~/.config/hypr/bindings.lua

# 2. Backup before changes
cp ~/.config/hypr/bindings.lua ~/.config/hypr/bindings.lua.bak.$(date +%s)

# 3. Make changes with Edit tool

# 4. Apply changes
# - Hyprland: auto-reloads on save, but MUST validate with `hyprctl reload` and `hyprctl configerrors`
# - pomme shell: shell.json and user plugin code under ~/.config/pomme/plugins/ hot-reload on save
# - Menus/launcher: ~/.config/pomme/extensions/pomme-menu.jsonc hot-reloads on save
# - Terminals: apply with `pomme restart terminal` (reloads running terminals; foot picks changes up in new windows)
```

### Reset to Defaults -- ALWAYS SEEK USER CONFIRMATION BEFORE RUNNING

When customizations go wrong:

```bash
# Reset specific config (creates backup automatically)
pomme refresh shell
pomme refresh hyprland

# The refresh command:
# 1. Backs up current config with timestamp
# 2. Copies default from $POMME_PATH/config/
# 3. Restarts the component where the refresh needs it (e.g. `refresh shell`)
```

## System Commands

```bash
pomme update system           # Full system update (dnf, flatpak, mise)
pomme version                 # Show pomme version
pomme-debug --no-sudo --print # Debug info (ALWAYS use these flags)
pomme system lock             # Lock screen
pomme system shutdown         # Shutdown
pomme system reboot           # Reboot
pomme system logout           # Log out
pomme system firmware         # Reboot into the BIOS/UEFI setup
pomme system tiny on          # Reboot into Tiny (until: pomme system tiny off)
```

**IMPORTANT:** Always run `pomme-debug` with `--no-sudo --print` flags to avoid interactive sudo prompts that will hang the terminal.

## Troubleshooting

```bash
# Get debug information (ALWAYS use these flags to avoid interactive prompts)
pomme-debug --no-sudo --print

# Reset specific config to defaults
pomme refresh <app>

# Refresh specific config file
# config-file path is relative to ~/.config/
# eg. `pomme refresh config hypr/hyprland.lua` will refresh ~/.config/hypr/hyprland.lua
pomme refresh config <config-file>

# Reset every pomme config in $HOME to defaults (destructive)
pomme reinstall configs

# Reinstall all pomme packages and reset every config (nuclear option;
# interactive, needs sudo and a visible terminal, offers a reboot)
pomme reinstall
```

Both reinstalls wipe customizations: confirm with the user before running either.

## Decision Framework

When user requests system changes:

1. **Is it a stock pomme command?** Use it directly
2. **Is it a config edit?** Edit in `~/.config/`, never `~/.local/share/pomme/`
3. **Is it a theme customization?** Follow [`theming.md`](theming.md); overlay or fork into `~/.config/pomme/themes/`, never edit a stock theme
4. **Is it automation?** Follow [`hooks.md`](hooks.md); use `pomme hook install` and the hook `.d` directories
5. **Is it a package install?** Use `pomme pkg add <pkgs...>` (dnf), or a Flatpak from Flathub for desktop apps Fedora lacks; see [`apps.md`](apps.md)
6. **Is it which app opens something?** Use `pomme default ...` or `xdg-mime`; see [`apps.md`](apps.md)
7. **Is it an environment variable?** `~/.bashrc` for terminals, `~/.config/uwsm/env` for the desktop; see [`system.md`](system.md)
8. **Is it built-in shell/plugin code?** Follow [`shell.md`](shell.md); clone it with `pomme plugin clone`, never edit the packaged copy
9. **Unsure if command exists?** Run `pomme commands` (or `pomme <group> --help` for one group)

### Reminder Requests

When the user asks to set a reminder, use `pomme reminder <minutes> [message]` directly. Convert natural language durations to minutes and title-case short reminder labels when appropriate.

```bash
pomme reminder 15 "Pickup Jack"
pomme reminder 60 "Check laundry"
pomme reminder show
pomme reminder clear
```

## Out of Scope

This skill intentionally does not cover pomme source development. Do not use this skill for:
- Editing files in `~/.local/share/pomme/` (`bin/`, `config/`, `default/`, `shell/`, `themes/`, `migrations/`, etc.)
- Creating or editing migrations
- Running `pomme dev ...` commands

## Example Requests

- "Change my theme to catppuccin" -> `pomme theme set catppuccin`
- "Add a keybinding for Super+E to open file manager" -> Check existing bindings first, then use `o.rebind` to replace one or `o.bind` to add one in `~/.config/hypr/bindings.lua`
- "Configure my external monitor" -> `pomme hyprland monitor scaling|resolution|rotate --monitor <name> ...`; edit `~/.config/hypr/monitors.lua` only for the extras in hyprland.md (disabled outputs, 10-bit, VRR, unlisted modes)
- "Make the window gaps smaller" -> Edit `~/.config/hypr/looknfeel.lua` (`pomme hyprland window gaps toggle` turns them off entirely)
- "Make windows square" -> `pomme hyprland corners sharp`
- "Turn on night light" -> `pomme toggle nightlight` (for a schedule, see `system.md`: hyprsunset must also be started from `autostart.lua`)
- "Make Firefox my default browser" -> `pomme default browser firefox` (installs it first if it's missing)
- "Use Ghostty instead of foot" -> `pomme install terminal ghostty` (installs it and makes it the default)
- "Open PDFs in another app" -> `xdg-mime default <app>.desktop application/pdf`
- "Add YouTube as an app" -> `pomme webapp install "YouTube" https://youtube.com <icon-url>`
- "Show a 12-hour clock" -> `pomme bar set pomme.clock format "h:mm AP"`
- "Move the bar to the bottom" -> `pomme bar position bottom`
- "Keep my laptop awake" -> `pomme toggle idle stay-awake`
- "Add a Danish keyboard layout" -> `kb_layout = "us,dk"` in `~/.config/hypr/input.lua` (or `pomme setup keyboard`)
- "Set an environment variable for all apps" -> A file in `~/.config/uwsm/env`, applied at next login
- "Make text bigger everywhere" -> `pomme display text size <9-20>`
- "Set a reminder to pickup jack in 15 minutes" -> `pomme reminder 15 "Pickup Jack"`
- "Show my reminders" -> `pomme reminder show`
- "Clear all reminders" -> `pomme reminder clear`
- "Customize the catppuccin theme colors" -> Overlay: put an edited `colors.toml` in `~/.config/pomme/themes/catppuccin/`, then re-apply the theme (see `theming.md`)
- "Run a script every time I change themes" -> Install it with `pomme hook install theme-set <script>`
- "Change how workspace labels are rendered" -> Clone `pomme.workspaces`, which switches the bar to `<username>.workspaces`, then edit the clone
- "Lock after ten minutes" -> Set `idle.lock` to `600` in `~/.config/pomme/shell.json`
- "Reset shell/bar to defaults" -> `pomme refresh shell`
- "Record my screen" -> `pomme screenrecord --fullscreen`, then `pomme screenrecord --stop-recording` (see `capture.md`)
