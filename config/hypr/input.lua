hl.config({
    input = {
        kb_layout = "us,ir",
        kb_variant = "",
        kb_options = "grp:win_space_toggle",
        kb_model = "",
        kb_rules = "",

        follow_mouse = 1,
        sensitivity = 0,

        repeat_delay = 250,
        repeat_rate = 35,

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Three-finger workspace gesture

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

-- Per-device configuration

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})
