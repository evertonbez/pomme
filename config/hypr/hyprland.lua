-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Pomme's bootstrap keeps path setup out of this user config.
dofile((os.getenv("POMME_PATH") or "/usr/share/pomme") .. "/default/hypr/bootstrap.lua")

-- Disable all Pomme default bindings. Add your own in hypr/bindings.lua.
-- pomme_default_bindings = false
--
-- Or disable only bindings for Pomme's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- pomme_preinstalled_bindings = false
--
-- Disable Pomme's default touchpad gestures. Add your own in hypr/input.lua.
-- pomme_default_gestures = false

-- Load Pomme defaults.
require("default.hypr.pomme")

-- Put your personal overrides in these files. They're loaded after Pomme's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })
