local keyboard = require("default.hypr.keyboard")

-- Essential application bindings.
o.bind("SUPER + RETURN", "Terminal", o.launch_terminal())
o.bind("SUPER + SHIFT + RETURN", "Browser", { pomme = "browser" })
o.bind("SUPER + SHIFT + F", "File manager", { pomme = "files" })
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { pomme = "files-cwd" })
o.bind("SUPER + SHIFT + B", "Browser", { pomme = "browser" })
o.bind("SUPER + SHIFT + ALT + B", "Browser (private)", { pomme = "browser --private" })
o.bind("SUPER + SHIFT + N", "Editor", { pomme = "editor" })

if o.preinstalled_bindings_enabled() then
  -- pomme: Pomme's own apps (omacalc, omawrite, cliamp, Obsidian,
  -- 1Password, herdr, regional web apps) are left out. Add yours in
  -- ~/.config/hypr/bindings.lua.
  o.bind("SUPER + ALT + RETURN", "Tmux", { pomme = "terminal-tmux" })
  o.bind("SUPER + SHIFT + Q", "Calculator", { launch = "gnome-calculator" })
  o.bind("XF86Calculator", "Calculator", { launch = "gnome-calculator" })
  if o.cmd_present("lazydocker") then
    o.bind("SUPER + SHIFT + D", "Docker", { tui = "lazydocker" })
  end
end
