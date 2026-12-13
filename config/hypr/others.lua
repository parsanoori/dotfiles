-- Environment variables

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- XWayland ghost windows
-- Exclude JetBrains applications from this rule.

hl.window_rule({
    name = "xwayland-ghost-windows",

    match = {
        float = true,
        class = "negative:^jetbrains-.*$",
        title = "^$",
        xwayland = true,
    },

    no_focus = true,
})

-- Always focus GoLand when it requests activation.

hl.window_rule({
    name = "goland-focus",

    match = {
        class = "^jetbrains-goland$",
    },

    focus_on_activate = true,
})
