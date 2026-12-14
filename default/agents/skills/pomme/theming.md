# Themes, Backgrounds, and Fonts

Read this before changing themes, backgrounds, fonts, theme colors, app icons, or the boot screen.
Making a new theme follows the pomme-make-theme skill.

## Theme Commands

```bash
pomme theme list              # Show available themes
pomme theme current           # Show current theme
pomme theme set <name>        # Apply theme ("Tokyo Night" and "tokyo-night" both work)
pomme theme bg next           # Cycle background
pomme theme bg set <path>     # Use any image or video as the background
pomme theme bg intro <enable|disable>  # Background intros
pomme theme install <url>     # Install from git repo
```

Additional user backgrounds for any theme (stock or custom) go in
`~/.config/pomme/backgrounds/<theme-slug>/`.

A theme installed from a git repo keeps everything but what runs code: its
`*.lua`, terminal configs, and `vscode.json` are regenerated from its
`colors.toml` instead, and named on stderr.

To change how pomme themes an app for every theme, write the template rather
than the theme: `~/.config/pomme/themed/<config-name>.tpl` overrides the
built-in one. See `docs/theming.md` in the pomme repo.

## Customizing a Stock Theme

Never edit stock themes under `~/.local/share/pomme/themes/` — changes are lost
on update. Two safe options:

**Overlay (preferred for small tweaks):** create a user theme directory with
the SAME slug containing only the files you want to change. When the theme is
applied, the stock theme is copied first and your files win on top:

```bash
mkdir -p ~/.config/pomme/themes/catppuccin
cp ~/.local/share/pomme/themes/catppuccin/colors.toml ~/.config/pomme/themes/catppuccin/
# Edit the copied colors.toml, then re-apply:
pomme theme set catppuccin
```

**Fork:** copy the whole stock theme under a new name for a fully independent
variant:

```bash
cp -r ~/.local/share/pomme/themes/catppuccin ~/.config/pomme/themes/catppuccin-custom
# Edit ~/.config/pomme/themes/catppuccin-custom/, then:
pomme theme set catppuccin-custom
```

## Fonts

```bash
pomme font list               # Available fonts
pomme font current            # Current font
pomme font set <name>         # Change the monospace font used everywhere
pomme font cjk [jp|kr|sc|tc|hk|default]  # Glyph forms for Chinese, Japanese, and Korean text
```

`pomme font list` shows installed Nerd Fonts; a new one comes from the menu's Install > Style > Font, or `pomme install font <display-name> <package> <family>`.

## App Icons

Icon sets are chosen apart from themes:

```bash
pomme icons list
pomme icons set <name>
pomme icons install <git-repo-url>
```

## Branding

The boot splash, its disk-unlock prompt and the login screen follow the theme's colors on their own. On Apple Silicon the disk-unlock prompt keeps pomme's default look, and nothing themes it.

```bash
pomme branding about <image|text|reset> # The logo shown by About (pomme launch about)
pomme branding screensaver <image|text|reset>
```
