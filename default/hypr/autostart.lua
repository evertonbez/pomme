hl.on("hyprland.start", function()
  -- Start the Quickshell desktop first: bar, wallpaper, notifications, OSD,
  -- lock screen, idle, polkit agent, and clipboard history all live in it.
  hl.exec_cmd("pomme-launch-shell")
  -- After the automatic login at boot, start on the lock screen.
  hl.exec_cmd("pomme-lock-on-start")
  -- Slow app launch fix -- set systemd and D-Bus activation vars before
  -- starting session services.
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")
end)
