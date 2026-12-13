-- General appearance

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 20,
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(33ccffee)",
                    "rgba(00ff99ee)",
                },
                angle = 45,
            },

            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1,
    },
})

-- Bezier curves

local curves = {
    easeOutQuint   = {{0.23, 1}, {0.32, 1}},
    easeInOutCubic = {{0.65, 0.05}, {0.36, 1}},
    linear         = {{0, 0}, {1, 1}},
    almostLinear   = {{0.5, 0.5}, {0.75, 1}},
    quick          = {{0.15, 0}, {0.1, 1}},
}

for name, points in pairs(curves) do
    hl.curve(name, {
        type = "bezier",
        points = points,
    })
end

-- Animations
-- Format: leaf, speed, bezier, optional style

local animations = {
    {"global",        10,   "default"},
    {"border",        5.39, "easeOutQuint"},
    {"windows",       4.79, "easeOutQuint"},
    {"windowsIn",     4.1,  "easeOutQuint", "popin 87%"},
    {"windowsOut",    1.49, "linear",       "popin 87%"},
    {"fadeIn",        1.73, "almostLinear"},
    {"fadeOut",       1.46, "almostLinear"},
    {"fade",          3.03, "quick"},
    {"layers",        3.81, "easeOutQuint"},
    {"layersIn",      4,    "easeOutQuint", "fade"},
    {"layersOut",     1.5,  "linear",       "fade"},
    {"fadeLayersIn",  1.79, "almostLinear"},
    {"fadeLayersOut", 1.39, "almostLinear"},
    {"workspaces",    1.94, "almostLinear", "fade"},
    {"workspacesIn",  1.21, "almostLinear", "fade"},
    {"workspacesOut", 1.94, "almostLinear", "fade"},
    {"zoomFactor",    7,    "quick"},
}

for _, animation in ipairs(animations) do
    hl.animation({
        leaf = animation[1],
        enabled = true,
        speed = animation[2],
        bezier = animation[3],
        style = animation[4],
    })
end
