local crux = require("crux")

-- Opacities
hl.window_rule({ match = { class = "^(spotify)$" },          opacity = "0.80 0.80", workspace = "3 silent" })
hl.window_rule({ match = { class = "^(discord)$" },          opacity = "0.90 0.90", workspace = "6 silent" })
hl.window_rule({ match = { class = "^(steam)$" },            opacity = "0.80 0.80", workspace = "2" })
hl.window_rule({ match = { class = "^(kitty)$" },            opacity = "0.80 0.80" })
hl.window_rule({ match = { class = "^(kitty-dropterm)$" },   opacity = "0.80 0.80", border_color = crux.colors.primary })

-- Floating
hl.window_rule({ match = { class = "^(nwg-look)$" },                                    float = true })
hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol)$" },                  float = true, size = {750, 550}, move = {1148, 28} })
hl.window_rule({ match = { class = "^(blueman-manager)$" },                             float = true, move = {1262, 32} })
hl.window_rule({ match = { class = "^(nm-applet)$" },                                   float = true })
hl.window_rule({ match = { class = "^(nm-connection-editor)$" },                        float = true })
hl.window_rule({ match = { class = "^(org.kde.polkit-kde-authentication-agent-1)$" },   float = true })
hl.window_rule({ match = { class = "^(pkhonor-PkHonor_jar)$" },                         float = true, size = {800, 500}, move = {560, 275} })

-- Steam
hl.window_rule({ match = { class = "^(steam)$", title = "^(Friends List)$" },           float = true })
hl.window_rule({ match = { class = "^(steam)$", title = "^()$" },                       stay_focused = true, min_size = {1, 1} })
hl.window_rule({ match = { class = "^(steam_app_1476970)$" },                           workspace = "2 silent" })
hl.window_rule({ match = { class = "^(steam_app_1374490)$"},                            workspace = "2 silent"})
hl.window_rule({ match = { class = "^(steam_app_2357570)$" },                           workspace = "2", monitor = "DP-2", fullscreen = true })
hl.window_rule({ match = { class = "^(org.prismlauncher.PrismLauncher)$" },           workspace = "6 silent" })

-- Minecraft: no confine rule. ATM9 runs on native Wayland via system GLFW
-- (Prism instance setting), which locks the pointer in-game and frees it in
-- menus. Re-enable this if an instance goes back to XWayland.
-- hl.window_rule({ match = { class = "^(Minecraft.*)$" },                              confine_pointer = true })

-- crux background layer
hl.layer_rule({
    name           = "crux-bg",
    match          = { namespace = "^(crux-wallpaper)$" },
    ignore_alpha   = 0.5,
    blur           = true,
    blur_popups    = true,
})

-- Frost whatever slides under the bar during workspace animations.
-- ignore_alpha keeps the blur inside the chamfered fill, off the clear corners.
hl.layer_rule({
    name         = "crux-bar",
    match        = { namespace = "^(crux-bar)$" },
    ignore_alpha = 0.3,
    blur         = true,
})

-- crux popups — same backdrop-blur treatment as crux-bg above, so their
-- near-opaque panels read clearly over whatever's behind them instead of
-- just tinting it.
--
-- crux-popup-host is the important one: eleven popups (sound, battery,
-- bluetooth, wifi, hue, microphone, brightness, clipboard, claude usage,
-- notification history, system stats) are SlideCards inside that single
-- always-mapped overlay now, not one PanelWindow each. The old per-popup
-- namespaces this rule used to list (crux-sound-menu, crux-wifi-menu,
-- crux-bluetooth-menu, crux-clipboard-menu, crux-claude-usage-menu) no
-- longer exist, so every one of those popups had silently lost its blur.
-- Keep this list in sync with the WlrLayershell.namespace values in the
-- shell: grep for it there rather than guessing.
--
-- Excludes crux-bar (the always-on bar chrome, not a popup),
-- crux-wallpaper (its own rule above) and crux-desktop-widgets (drawn
-- against the wallpaper, nothing to blur behind it).
hl.layer_rule({
    name         = "crux-popups",
    match        = { namespace = "^(crux-popup-host|crux-launcher|crux-control-center|crux-settings|crux-wallpaper-browser|crux-media-player|crux-sidebar|crux-calendar|crux-notifications|crux-osd|crux-qsmenu|crux-polkit|crux-hook-edit|crux-toast|crux-tooltip)$" },
    ignore_alpha = 0.5,
    blur         = true,
    blur_popups  = true,
})

-- The session menu's backdrop is deliberately near-transparent (it exists
-- only to give the blur something to sit on), so it needs its own rule:
-- the shared ignore_alpha of 0.5 above would skip it entirely.
hl.layer_rule({
    name         = "crux-power-menu",
    match        = { namespace = "^(crux-power-menu)$" },
    ignore_alpha = 0.05,
    blur         = true,
    blur_popups  = true,
})
