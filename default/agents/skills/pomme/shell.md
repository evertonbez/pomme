# pomme Shell: Bar, Widgets, and Idle

Read this before changing the status bar layout, notifications, built-in
widgets, or idle/lock behavior. Writing a new plugin or widget, or the QML of
a cloned one, follows the pomme-make-plugin skill.

The bar, dock, notification daemon, settings panel, and assorted overlays all
run inside a single long-running Quickshell process (logged in the journal as
`pomme-shell`). The `pomme-shell` command is its IPC client.

```
~/.config/pomme/shell.json             # User overrides: bar, plugins, idle
~/.config/pomme/plugins/<plugin-id>/   # User-owned shell plugins
$POMME_PATH/config/pomme/shell.json  # Canonical defaults
```

The shell hot-reloads `shell.json` on save — no restart needed for layout
changes. `idle.screensaver` and `idle.lock` are seconds since user idle began.

**Commands:** `pomme restart shell`, `pomme refresh shell`

## Bar Layout

Use the `pomme bar` group to move and manage widgets:

```bash
pomme bar position [top|bottom|left|right]
pomme bar background [opaque|glassy|none|cycle]
pomme bar move pomme.clock --section right
pomme bar put pomme.keyboard-layout --after pomme.clock   # Add a widget
pomme bar set pomme.clock format "dddd h:mm AP"             # A widget's own option (here a 12-hour clock)
pomme bar get pomme.clock format
pomme bar reset                                               # Back to the built-in bar
pomme toggle bar [on|off]                                     # Hide or show it (on hides)
```

For layout edits beyond what the commands cover, edit the bar configuration
in `~/.config/pomme/shell.json`; it hot-reloads on save.

`bar.layout` has five sections, in the order they run along the bar: `left`,
`centerBegin`, `center`, `centerEnd`, and `right`, plus `tray`, drawn inside
the tray's drawer. `center` is a box in the middle of the bar whose widgets
are centered as one group; `centerBegin` and `centerEnd` hang off its two
edges. Put a widget beside the clock in `centerBegin` or `centerEnd`, not in
`center`, or the clock moves off center.

## Dock

The dock shows on every workspace. As it comes (`first-app`), it is out while the workspace is empty and hidden until the pointer reaches its edge once the workspace has a window; `always` keeps it out and `hidden` keeps it hidden. `off` turns it off. Its pinned apps are desktop ids (`dock.pinned` in `shell.json`):

```bash
pomme dock position [top|bottom|left|right]
pomme dock visibility [always|first-app|hidden|off]
pomme dock pin folio
pomme dock unpin folio
pomme refresh dock                 # back to the default settings and pinned apps
```

## Customizing Built-In Plugins and Widgets

To customize a built-in bar widget, never edit `$POMME_PATH/shell/plugins/`.
Clone it into the user plugin directory instead:

```bash
pomme plugin clone pomme.workspaces
# Edit ~/.config/pomme/plugins/<username>.workspaces/; saved changes reload automatically.
```

Cloning switches the bar to the cloned copy (e.g. `<username>.workspaces`),
which is yours to edit and survives updates. Follow the pomme-make-plugin
skill for the QML you write in it.

Saving a file anywhere under `~/.config/pomme/plugins/` reloads plugin code
automatically. If a change somehow fails to apply, force a reload with
`pomme-shell shell reloadPlugins`.

## Idle and Lock

Set `idle.screensaver` and `idle.lock` in `~/.config/pomme/shell.json`,
in seconds since user idle began. Example: "lock after ten minutes" means
setting `idle.lock` to `600`.
