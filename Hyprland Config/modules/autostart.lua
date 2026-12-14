hl.on("hyprland.start", function()

    hl.exec_cmd("qs")

    hl.exec_cmd("hypridle")

    hl.exec_cmd("swayosd-server")
    hl.exec_cmd("swaync")

    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("awww img ~/.cache/wallpaper")
    hl.exec_cmd("matugen image ~/.cache/wallpaper")

    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

end)
