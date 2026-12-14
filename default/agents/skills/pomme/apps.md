# Apps: Defaults, Launchers, and Installing

Read this before changing which app opens something, adding a web app or TUI launcher, or installing or removing software.

## Default Applications

| Role | Default | Change it with |
|------|---------|----------------|
| Terminal | foot | `pomme default terminal <alacritty\|foot\|ghostty\|kitty>` |
| Browser | Google Chrome | `pomme default browser <chromium\|chrome\|brave\|brave-origin\|edge\|firefox\|zen\|ladybird>` |
| Editor (GUI and `$EDITOR`) | Plain | `pomme default editor <plain\|code\|cursor\|zed\|sublime_text\|helix\|vim\|emacs\|nvim>` |
| Dictation | Superwhisper | `pomme default dictation <superwhisper\|voxtype\|hex>` |
| Coding agent | chosen at first use | `pomme default agent <claude\|codex\|opencode\|pi\|...>` |
| Files | Folio | `xdg-mime default <app>.desktop inode/directory`, and rebind Super+Shift+F, which always opens Folio |
| Images, video, music | Omaview | `xdg-mime default <app>.desktop <mimetype>` |
| PDF | Papers | `xdg-mime default <app>.desktop application/pdf` |
| Markdown | Omawrite | `xdg-mime default <app>.desktop text/markdown` |
| Email links | HEY web app | `xdg-mime default <app>.desktop x-scheme-handler/mailto` |

Each `pomme default` command prints the current choice when run without an argument, and the same choices are in the menu under Setup > Defaults. `pomme install terminal <name>` installs a terminal and switches to it; `pomme install browser <name>` only installs, so change the browser with `pomme default browser <name>`, which installs a missing one first. The terminal is reached through `xdg-terminal-exec` (`$TERMINAL`), and every editor through `pomme-launch-editor` (`$EDITOR`), so bindings and scripts that use those follow the choice.

`xdg-mime default` writes `~/.config/mimeapps.list`, which overrides pomme's defaults in `/usr/share/applications/mimeapps.list`. Leave `~/.config/hyprland-mimeapps.list` alone: it routes web links through `pomme-browser.desktop`, which opens them in whichever browser is the default.

pomme also ships Omacalc, Omacut (video trimming), Hype (presentations), Monologue (webcam recording), Signed (PDF signing), Obsidian, LibreOffice, Pinta, LocalSend, Fantasi (image and media models), Flowtunes (endless music from the local music model), btop (Activity), and the HEY, ChatGPT and Grok web apps. `pomme menu keybindings --print` shows which of them have hotkeys.

## Web Apps and TUIs

A web app opens a site in its own browser window with its own launcher entry; a TUI launcher opens a terminal program in its own window. Both write a `.desktop` file to `~/.local/share/applications/`, so they show in the app launcher:

```bash
pomme webapp install "YouTube" https://youtube.com https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/youtube.png
pomme webapp remove YouTube
pomme tui install "Disk Usage" "dust" float <icon-url-or-name>   # window style: float or tile
pomme tui remove "Disk Usage"
```

Run either without arguments for an interactive prompt. To put one on a key, use the `{ webapp = ... }` or `{ tui = ... }` binding forms in [`hyprland.md`](hyprland.md).

## Installing and Removing Software

pomme runs on **Fedora**: packages come from `dnf` (Fedora repos, RPM Fusion and COPRs) and desktop apps also from Flathub. There is no pacman, AUR or `pomme install ...` catalog.

```bash
pomme pkg add <pkg...>          # sudo dnf install, skipping what is already installed
pomme pkg drop <pkg...>         # sudo dnf remove, only what is installed
pomme pkg install / pkg remove  # Fuzzy pickers (dnf) for browsing what to add or remove
pomme flatpak install / remove  # Fuzzy pickers for Flathub apps
sudo dnf copr enable <owner/repo>   # Extra repo for a package Fedora lacks (prefer official repos first)
mise use -g <tool>@latest           # Dev tools and language runtimes (node, python, go, ...)
```

The menu's Install and Remove sections (Package, Flatpak, Web App) hold the same. To make an install part of every new pomme machine, add it to `~/.local/share/pomme/install/apps.packages` (dnf), `apps.flatpak` or `apps.mise`.
