local programs = require("programs")

hl.on("hyprland.start", function()
    hl.exec_cmd(programs.terminal)
    hl.exec_cmd("waybar")
    hl.exec_cmd([[cd "${XDG_CONFIG_HOME:-$HOME/.config}/hypr" && exec hyprpaper --config "$PWD/hyprpaper.conf"]])
end)
