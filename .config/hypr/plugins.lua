-- Hyprland reloads this once hyprpm has loaded the plugin.
if not (hl.plugin and hl.plugin.scrolloverview) then return end

hl.config({
    plugin = {
        scrolloverview = {
            input = {
              scrolling_mode = 3,
            },
            gesture_distance = 300, -- how far is the "max" for the gesture
            scale = 0.5, -- preferred overview scale
            workspace_gap = 100,
            layout = "vertical", -- vertical or horizontal
            wallpaper = 2, -- 0: global only, 1: per-workspace only, 2: both
            blur = true, -- blur only the main overview wallpaper



            shadow = {
                enabled = true,
                range = 50,
                color = "rgba(00000099)", -- explicit: fallback to decoration:shadow:color renders white
            },
        },
    },
})
