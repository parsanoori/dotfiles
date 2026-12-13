local programs = require("programs")
local mod = "SUPER"
local dsp = hl.dsp

-- Applications

hl.bind(mod .. " + T", dsp.exec_cmd(programs.terminal))
hl.bind(mod .. " + E", dsp.exec_cmd(programs.fileManager))
hl.bind(mod .. " + R", dsp.exec_cmd(programs.menu))

-- Session management

hl.bind(mod .. " + M", dsp.exit())

hl.bind(
    mod .. " + 0",
    dsp.exec_cmd("hyprlock")
)

-- Window management

hl.bind(mod .. " + Q", dsp.window.close())

hl.bind(
    mod .. " + V",
    dsp.window.float({ action = "toggle" })
)

hl.bind(mod .. " + P", dsp.window.pseudo())

-- Previously disabled binding
-- hl.bind(mod .. " + J", dsp.layout("togglesplit"))

-- Vim-style focus and window movement

local directions = {
    h = "left",
    j = "down",
    k = "up",
    l = "right",
}

for key, direction in pairs(directions) do
    hl.bind(
        mod .. " + " .. key,
        dsp.focus({ direction = direction })
    )

    hl.bind(
        mod .. " + SHIFT + " .. key,
        dsp.window.move({ direction = direction })
    )
end

-- Vim-style window resizing

local resize = {
    h = { x = -20, y = 0 },
    j = { x = 0, y = 20 },
    k = { x = 0, y = -20 },
    l = { x = 20, y = 0 },
}

for key, offset in pairs(resize) do
    hl.bind(
        mod .. " + CTRL + " .. key,

        dsp.window.resize({
            x = offset.x,
            y = offset.y,
            relative = true,
        }),

        { repeating = true }
    )
end

-- Workspaces 1 through 10

for workspace = 1, 9 do
    local key = workspace % 10

    hl.bind(
        mod .. " + " .. key,
        dsp.focus({ workspace = workspace })
    )

    hl.bind(
        mod .. " + SHIFT + " .. key,
        dsp.window.move({
            workspace = workspace,
        })
    )
end

-- Special workspace

hl.bind(
    mod .. " + S",
    dsp.workspace.toggle_special("magic")
)

hl.bind(
    mod .. " + SHIFT + S",
    dsp.window.move({
        workspace = "special:magic",
    })
)

-- Workspace scrolling

hl.bind(
    mod .. " + mouse_down",
    dsp.focus({ workspace = "e+1" })
)

hl.bind(
    mod .. " + mouse_up",
    dsp.focus({ workspace = "e-1" })
)

-- Mouse-based window movement and resizing

hl.bind(
    mod .. " + mouse:272",
    dsp.window.drag(),
    { mouse = true }
)

hl.bind(
    mod .. " + mouse:273",
    dsp.window.resize(),
    { mouse = true }
)

-- Volume and brightness

local multimedia = {
    XF86AudioRaiseVolume =
        "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+",

    XF86AudioLowerVolume =
        "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-",

    XF86AudioMute =
        "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle",

    XF86AudioMicMute =
        "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle",

    XF86MonBrightnessUp =
        "brightnessctl -e4 -n2 set 5%+",

    XF86MonBrightnessDown =
        "brightnessctl -e4 -n2 set 5%-",
}

for key, command in pairs(multimedia) do
    hl.bind(
        key,
        dsp.exec_cmd(command),
        {
            locked = true,
            repeating = true,
        }
    )
end

-- Media playback

local playback = {
    XF86AudioNext = "playerctl next",
    XF86AudioPause = "playerctl play-pause",
    XF86AudioPlay = "playerctl play-pause",
    XF86AudioPrev = "playerctl previous",
}

for key, command in pairs(playback) do
    hl.bind(
        key,
        dsp.exec_cmd(command),
        { locked = true }
    )
end
