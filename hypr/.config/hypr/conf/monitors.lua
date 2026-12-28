-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Pin the mode explicitly: on cold boot the Samsung over DP sometimes reports
-- an incomplete EDID, and "preferred" then picks a low fallback resolution.
hl.monitor({
    output   = "DP-1",
    mode     = "3840x2160@60",
    position = "0x0",
    scale    = "1.2",
})

-- Fallback rule for any other display that gets plugged in
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "1",
})
