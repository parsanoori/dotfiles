local programs = require("programs")

hl.on("hyprland.start", function()
    hl.exec_cmd(programs.terminal)
    hl.exec_cmd("waybar")
    hl.exec_cmd([[test -r "$HOME/.local/share/wallpapers/night.jpg" && exec hyprpaper]])
end)
