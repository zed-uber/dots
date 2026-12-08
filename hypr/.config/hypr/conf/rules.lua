-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- See https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

hl.window_rule({
    name  = "wiremix-float",
    match = { title = "wiremix" },
    float = true,
    size  = "1000 800",
})

hl.window_rule({
    name  = "btop-float",
    match = { title = "btop" },
    float = true,
    size  = "1900 1300",
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name  = "zen-pip",
    match = { class = "zen", title = "Picture-in-Picture" },
    float = true,
    pin   = true,
    keep_aspect_ratio = true,
})

-- Keep workspaces 1-5 alive when empty, so the bar always shows them (dimmed when empty).
for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), persistent = true })
end
