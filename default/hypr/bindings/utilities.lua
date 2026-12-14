local keyboard = require("default.hypr.keyboard")

o.bind("SUPER + SPACE", "Pomme menu", { menu = "root" })
o.bind("SUPER + ALT + SPACE", "Apps", { ipc = "pomme.dock.apps" })
o.bind("SUPER + CTRL + C", "Capture menu", { menu = "capture" })
o.bind("SUPER + CTRL + O", "Toggle menu", { menu = "toggle" })
o.bind("SUPER + SHIFT + code:201", "Pomme menu", { menu = "root" })
o.bind("SUPER + ESCAPE", "System menu", { menu = "system" })
o.bind("XF86PowerOff", "Power menu", { menu = "system" }, { locked = true })
o.bind("SUPER + K", "Keybindings", { menu = "learn.keybindings" })
o.bind("SUPER + SHIFT + CTRL + A", "Claude Code", "pomme-agent-open")
o.bind_toggle("SUPER + SHIFT + SPACE", "Toggle top bar", "bar")
o.bind("SUPER + CTRL + SPACE", "Background switcher", { menu = "background" })
o.bind("SUPER + CTRL + W", "Background switcher", { menu = "background" })
o.bind("SUPER + SHIFT + CTRL + SPACE", "Theme menu", { menu = "theme" })
o.bind("SUPER + CTRL + T", "Theme menu", { menu = "theme" })
o.bind("SUPER + CTRL + E", "Emojis", { panel = "pomme.emojis" })
o.bind("SUPER + BACKSPACE", "Toggle transparency on a window", "pomme-hyprland-window-transparency-toggle")
o.bind("SUPER + SHIFT + BACKSPACE", "Toggle window gaps", "pomme-hyprland-window-gaps-toggle")

-- xkbcommon names the comma keysym "comma"; the upper-case "COMMA" does not match.
o.bind("SUPER + comma", "Dismiss, invoke, or focus last notification", { ipc = "notifications.act" })
o.bind("SUPER + SHIFT + comma", "Dismiss all notifications", { ipc = "notifications.dismissAll" })
o.bind("SUPER + CTRL + comma", "Control notifications with the keyboard", { ipc = "notifications.keyboard" })
o.bind("SUPER + ALT + comma", "Dismiss last notification", { ipc = "notifications.dismissOne" })
o.bind("SUPER + SHIFT + ALT + comma", "Open notification history", { ipc = "notifications.showHistory" })
o.bind("SUPER + CTRL + ALT + comma", "Toggle silencing notifications", { ipc = "notifications.toggleDnd" })

o.bind_toggle("SUPER + CTRL + I", "Toggle locking on idle", "idle")
o.bind("switch:on:Lid Switch", nil, "pomme-system-lid-close", { locked = true })
o.bind("switch:off:Lid Switch", nil, "pomme-system-lid-open", { locked = true })

o.bind("PRINT", "Screenshot", "pomme-capture-screenshot")
o.bind("SUPER + CTRL + ALT + C", "Screenshot", "pomme-capture-screenshot")
o.bind("SUPER + PRINT", "Color picker", "pomme-capture-color")

o.bind("SUPER + CTRL + ALT + T", "Show time", "pomme-notification-time")
o.bind("SUPER + CTRL + ALT + B", "Show battery remaining", "pomme-notification-battery")

o.bind("SUPER + CTRL + A", "Audio", { panel = "pomme.audio" })
o.bind("SUPER + CTRL + B", "Bluetooth", { panel = "pomme.bluetooth" })
o.bind("SUPER + CTRL + ALT + D", "Calendar", { panel = "pomme.clock" })
o.bind("SUPER + CTRL + N", "Network", { panel = "pomme.network" })
o.bind("SUPER + CTRL + P", "Power", { panel = "pomme.power" })
o.bind("SUPER + SHIFT + T", "Activity", { tui = "btop" })

o.bind("SUPER + CTRL + Z", "Zoom in", function()
  local zoom = hl.get_config("cursor.zoom_factor") or 1
  hl.config({ cursor = { zoom_factor = zoom + 1 } })
end)

o.bind("SUPER + CTRL + ALT + Z", "Reset zoom", function()
  hl.config({ cursor = { zoom_factor = 1 } })
end)

o.bind("SUPER + CTRL + L", "Lock system", "pomme-system-lock")
