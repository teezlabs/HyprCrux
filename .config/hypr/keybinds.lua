local mainMod     = "SUPER"
local ipc         = "qs -c crux ipc call"
local terminal    = "kitty"
local fileManager = "kitty -e yazi"
local browser     = "firefox"
local discord     = "discord"
local editor      = "kitty -e nvim"

local function mod(extra, key)
    if extra == "" then return mainMod .. " + " .. key end
    return mainMod .. " + " .. extra .. " + " .. key
end


----- crux binds -----
hl.bind(mod("",      "A"),     hl.dsp.exec_cmd(ipc .. " launcher toggle"))
hl.bind(mod("",      "S"),     hl.dsp.exec_cmd(ipc .. " controlCenter toggle"))
hl.bind(mod("",      "comma"), hl.dsp.exec_cmd(ipc .. " settings toggle"))


----- Media keys -----
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(ipc .. " volume increase"),     { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(ipc .. " volume decrease"),     { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(ipc .. " volume muteOutput"),   { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(ipc .. " brightness increase"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. " brightness decrease"), { locked = true, repeating = true })


----- App launchers / actions -----
hl.bind(mod("",       "F"),      hl.dsp.exec_cmd(browser))
hl.bind(mod("",       "R"),      hl.dsp.exec_cmd("pypr toggle term"))
hl.bind(mod("",       "D"),      hl.dsp.exec_cmd(discord))
hl.bind(mod("SHIFT",  "F"),      hl.dsp.window.fullscreen())
hl.bind(mod("",       "L"),      hl.dsp.exec_cmd(ipc .. " lockscreen lock"))
hl.bind(mod("",       "W"),      hl.dsp.exec_cmd(ipc .. " wallpaperBrowser toggle"))
hl.bind(mod("",       "G"),      hl.dsp.window.pin())
hl.bind(mod("SHIFT",  "E"),      hl.dsp.exec_cmd(editor))

hl.bind(mod("",      "T"),      hl.dsp.exec_cmd(terminal))
hl.bind(mod("",      "Q"),      hl.dsp.window.close())
hl.bind(mod("",      "ESCAPE"), hl.dsp.exit())
hl.bind(mod("",      "E"),      hl.dsp.exec_cmd(fileManager))
hl.bind(mod("",      "V"),      hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod("SHIFT", "P"),      hl.dsp.window.pseudo())
hl.bind(mod("",      "J"),      hl.dsp.layout("togglesplit"))
hl.bind(mod("",      "slash"),  hl.dsp.exec_cmd("qs -c keybinds"))
hl.bind(mod("",      "X"),      hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/autoclick left"))
hl.bind(mod("SHIFT", "X"),      hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/autoclick right"))


----- Focus -----
hl.bind(mod("", "left"),  hl.dsp.focus({ direction = "l" }))
hl.bind(mod("", "right"), hl.dsp.focus({ direction = "r" }))
hl.bind(mod("", "up"),    hl.dsp.focus({ direction = "u" }))
hl.bind(mod("", "down"),  hl.dsp.focus({ direction = "d" }))


----- Workspaces -----
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod("",      tostring(key)), hl.dsp.focus({ workspace = i }))
    hl.bind(mod("SHIFT", tostring(key)), hl.dsp.window.move({ workspace = i }))
    hl.bind(mod("ALT",   tostring(key)), hl.dsp.window.move({ workspace = i, follow = false }))
end

hl.bind(mod("CTRL + ALT", "right"), hl.dsp.window.move({ workspace = "r+1" }))
hl.bind(mod("CTRL + ALT", "left"),  hl.dsp.window.move({ workspace = "r-1" }))

-- Scrolling layout: move along the scroll axis into its own column instead of
-- stacking into the neighbour's. Pulls the window out if it's stacked, swaps
-- columns if it's alone, and moves to the next monitor once it's at the edge.
-- Columns run left/right on the main monitor and up/down on the vertical one.
local function move_column(dir)
    local win = hl.get_active_window()
    if not win then return end

    local col = win.layout and win.layout.column
    local vertical = (win.monitor.transform or 0) % 2 == 1
    local prev, next = "l", "r"
    if vertical then prev, next = "u", "d" end

    if win.floating or not col or (dir ~= prev and dir ~= next) then
        hl.dispatch(hl.dsp.window.move({ direction = dir }))
        return
    end

    -- swapcol always takes l/r, meaning previous/next column
    local swap = dir == prev and "l" or "r"

    if #col.windows > 1 then
        local mate = col.windows[1].address == win.address and col.windows[2] or col.windows[1]
        hl.dispatch(hl.dsp.layout("expel"))
        local mine = hl.get_active_window().layout.column.index
        local theirs = mate.layout.column.index
        if (swap == "l" and mine > theirs) or (swap == "r" and mine < theirs) then
            hl.dispatch(hl.dsp.layout("swapcol " .. swap))
        end
        return
    end

    local last = 0
    for _, w in ipairs(hl.get_windows()) do
        if w.workspace.id == win.workspace.id and not w.floating and w.layout and w.layout.column then
            last = math.max(last, w.layout.column.index)
        end
    end

    if (swap == "l" and col.index > 0) or (swap == "r" and col.index < last) then
        hl.dispatch(hl.dsp.layout("swapcol " .. swap))
    else
        hl.dispatch(hl.dsp.window.move({ direction = dir }))
    end
end

hl.bind(mod("SHIFT + CTRL", "left"),  function() move_column("l") end)
hl.bind(mod("SHIFT + CTRL", "right"), function() move_column("r") end)
hl.bind(mod("SHIFT + CTRL", "up"),    function() move_column("u") end)
hl.bind(mod("SHIFT + CTRL", "down"),  function() move_column("d") end)

hl.bind(mod("SHIFT", "S"), hl.dsp.workspace.toggle_special("magic"))

hl.bind(mod("SHIFT", "mouse_down"), hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod("SHIFT", "mouse_up"),   hl.dsp.focus({ workspace = "e-1" }))


----- Mouse drag / resize -----
hl.bind(mod("", "mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod("", "mouse:273"), hl.dsp.window.resize(), { mouse = true })


----- Screenshots -----
local home = os.getenv("HOME")
hl.bind(mod("",     "P"),     hl.dsp.exec_cmd(home .. "/.local/bin/rishot"))
hl.bind(mod("CTRL", "P"),     hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/screenshot.sh sf"))
hl.bind(mod("ALT",  "P"),     hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/screenshot.sh m"))
hl.bind("print",         hl.dsp.exec_cmd(home .. "/.local/bin/rishot monitor"))
hl.bind("SHIFT + print", hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/screenshot.sh p"))

----- Audio (scripted) -----
hl.bind("F11",                  hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/volumecontrol.sh -o d"), { locked = true, repeating = true })
hl.bind("F12",                  hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/volumecontrol.sh -o i"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/volumecontrol.sh -i m"), { locked = true })
hl.bind("XF86AudioPlay",        hl.dsp.exec_cmd("playerctl play-pause"),                                { locked = true })
hl.bind("XF86AudioPause",       hl.dsp.exec_cmd("playerctl play-pause"),                                { locked = true })
hl.bind("XF86AudioNext",        hl.dsp.exec_cmd("playerctl next"),                                       { locked = true })
hl.bind("XF86AudioPrev",        hl.dsp.exec_cmd("playerctl previous"),                                   { locked = true })


----- Quickshell overview -----
hl.bind("ALT + TAB", function()
    if hl.plugin and hl.plugin.scrolloverview then
        hl.plugin.scrolloverview.overview("toggle all")
    end
end)


----- ScrollOverview: scroll windows by default, hold Shift to scroll workspaces -----
local shiftPressed = {
    left = false,
    right = false,
}

local function set_scrolling_mode(mode)
    if not (hl.plugin and hl.plugin.scrolloverview) then return end
    hl.config({
        plugin = {
            scrolloverview = {
                input = {
                    scrolling_mode = mode,
                },
            },
        },
    })
end

local function reset_scrolling_mode()
    shiftPressed.left = false
    shiftPressed.right = false
    set_scrolling_mode(3) -- default: scroll changes windows/columns
end

local function set_shift_pressed(side, pressed)
    shiftPressed[side] = pressed
    set_scrolling_mode((shiftPressed.left or shiftPressed.right) and 2 or 3) -- shift held: scroll changes workspace
end

reset_scrolling_mode()

hl.bind("Shift_L", function()
    set_shift_pressed("left", true)
end, { transparent = true, non_consuming = true })

hl.bind("Shift_R", function()
    set_shift_pressed("right", true)
end, { transparent = true, non_consuming = true })

hl.bind("SHIFT + Shift_L", function()
    set_shift_pressed("left", false)
end, {
    release = true,
    transparent = true,
    non_consuming = true,
})

hl.bind("SHIFT + Shift_R", function()
    set_shift_pressed("right", false)
end, {
    release = true,
    transparent = true,
    non_consuming = true,
})




----- Adjust gaps -----
hl.bind(mod("SHIFT", "UP"),    hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/gaps_out.sh up"),   { repeating = true })
hl.bind(mod("SHIFT", "DOWN"),  hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/gaps_out.sh down"), { repeating = true })
hl.bind(mod("SHIFT", "left"),  hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/gaps_in.sh down"),  { repeating = true })
hl.bind(mod("SHIFT", "right"), hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/gaps_in.sh up"),    { repeating = true })


----- Scrolling layout -----
hl.bind(mod("",      "bracketleft"),  hl.dsp.layout("move -col"))
hl.bind(mod("",      "bracketright"), hl.dsp.layout("move +col"))
hl.bind(mod("",      "mouse_up"),     hl.dsp.layout("move -col"))
hl.bind(mod("",      "mouse_down"),   hl.dsp.layout("move +col"))
hl.bind(mod("SHIFT", "r"),            hl.dsp.layout("colresize +conf"))
hl.bind(mod("CTRL", "left"),          hl.dsp.layout("consume"))
hl.bind(mod("CTRL", "right"),         hl.dsp.layout("expel"))

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "scroll_move" 
})

hl.gesture({
  fingers = 3,
  direction = "vertical",
  action = "workspace"
})


hl.gesture({ fingers = 4, direction = "down", mods = "SUPER", action = "special", workspace_name = "scratchpad", disable_inhibit = true })

hl.gesture({
  fingers = 4,
  direction = "up",
  action = function()
    if hl.plugin and hl.plugin.scrolloverview then
      hl.plugin.scrolloverview.overview("toggle")
    end
  end,
})
