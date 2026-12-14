# System: Environment, Toggles, Hardware, and Updates

Read this before setting environment variables or changing idle, power, language, network, audio, security, or update behavior.

## Environment Variables and Shell Setup

- Shell aliases, functions, and exports for terminals go in `~/.bashrc`. Updates never overwrite it.
- Variables the whole desktop should see go in a file in `~/.config/uwsm/env.d/` (e.g. `~/.config/uwsm/env.d/20-mine`, with `export NAME=value` lines). They take effect at the next login. These files run before the desktop starts, so a shell error in one sends the user back to the login screen: keep the syntax plain, and tell the user that moving the file out of `env.d` undoes it.
- pomme's own session defaults (`TERMINAL=xdg-terminal-exec`, `EDITOR="pomme-launch-editor --inline"`, and so on) are in `$POMME_PATH/default/uwsm/default`; override them in `env.d` rather than editing `~/.config/uwsm/default`.

## Toggles

```bash
pomme toggle idle [stay-awake|allow-idle|status]   # Keep the machine awake (Super+Ctrl+I)
pomme toggle notification silencing                # Do not disturb
pomme toggle nightlight                            # Warm the screen now
pomme toggle screensaver                           # Screensaver on idle
pomme toggle suspend                               # Suspend in the system menu
pomme toggle crash-capture                         # "Process crashed" notifications
pomme crash mute <program> [on|off]                # ...for one program only
```

A scheduled night light needs hyprsunset running from login: set the profiles in `~/.config/hypr/hyprsunset.conf`, add `o.launch_on_start("hyprsunset")` to `~/.config/hypr/autostart.lua`, then `pomme restart hyprsunset` to start it now.

## Language, Region, and Time

```bash
pomme language [<code>|list]     # Display language of pomme and its apps
pomme region formats [<code>|list|default]  # How dates, times, numbers, and units are written
pomme menu timezone              # Pick the timezone
pomme weather location --set <place>
```

## Power and Sleep

```bash
pomme powerprofiles list
pomme powerprofiles set [autodetect|ac|battery] [power-saver|balanced|performance]  # Remembered per power source
pomme hibernation setup          # Or: pomme hibernation remove
```

Idle and lock timing is in [`shell.md`](shell.md).

## Network, Bluetooth, and Audio

Network and Bluetooth panels are on Super+Ctrl+N and Super+Ctrl+B, and `nmtui` works for anything they don't cover.

```bash
pomme dns [Cloudflare|Google|DHCP|Custom]
pomme network band [auto|2.4|5|6]          # Pin the Wi-Fi band
pomme network password <interface>         # Print the Wi-Fi password
pomme network speedtest [down|up]
pomme bluetooth power <on|off|toggle>
pomme audio output switch                  # Next output, keeping mute
pomme audio input mute
pomme restart audio|bluetooth|wifi|trackpad   # When one gets stuck
```

## Security

```bash
pomme security fingerprint           # Fingerprint for sudo, polkit and the lock screen
pomme security fido2                 # Security key for sudo and polkit
pomme security sshd                  # SSH server, firewall, and an authorized key
pomme security ssh agent             # Make the TPM agent the SSH agent (TPM computers), replacing gcr
pomme security ssh key               # This computer's TPM-bound SSH public key, created on first use; none without a TPM
pomme security ssh publish           # Add that key to the user's GitHub account
pomme security ssh revoke            # Open GitHub's key page to delete this or a lost machine's key
pomme security ssh sync [GITHUB-USER] # Authorize a GitHub account's keys to log in here, dropping ones removed there
pomme security sudoless docker
pomme security passwordless sudo [MINUTES|permanent]
pomme security passwordless login [1|3|always]
pomme security password              # Change the login password, and the system disk's with it
pomme security secure boot           # Guide through enabling, checking, or disabling UEFI Secure Boot
pomme drive password                 # Change another encrypted drive's password
```

`fingerprint`, `fido2`, `sshd`, `sudoless docker`, `passwordless sudo`, and `passwordless login` take `--disable` to turn them off and `--active` to check them (exit 0 when on).

`ssh agent --active` checks the TPM agent. Use `ssh agent --gcr` to check the older gcr agent and `ssh agent --disable-gcr` (or its legacy alias `--disable`) to disable it. `ssh sync --active` checks whether any GitHub accounts are managed.

These are interactive: run them in a terminal the user can see.

## Updates, Snapshots, and Recovery

```bash
pomme update system                 # dnf upgrade --refresh, flatpak update, mise upgrade (menu: Update > System)
pomme update firmware               # fwupd
pomme snapshot create [desc]        # snapper snapshot of / and /home
pomme snapshot list
sudo snapper -c root undochange <n>..0   # Undo system changes since snapshot n (confirm with the user first)
```

pomme itself is a git checkout in `~/.local/share/pomme`. Update it with `cd ~/.local/share/pomme && git pull && ./install.sh` (re-runnable; changed files in `~/.config` get a `.bak-<date>` copy first).

## AI Agent

`pomme agent` opens Claude Code in `~/Work` in a centered floating window (the bar's robot icon and Super+Shift+Ctrl+A open or focus it). The pomme skills are linked into `~/.claude/skills` and `~/.agents/skills` by `pomme-agent-skills-link`. Personal rules for the agent go in `~/.claude/CLAUDE.md`.
