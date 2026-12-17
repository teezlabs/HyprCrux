------------------
---- MONITORS ----
------------------

hl.monitor({ output = "DP-2", mode = "1920x1080@100", position = "0x250", scale = 1 })
hl.monitor({ output = "DP-1", mode = "1920x1080@100", position = "auto",  scale = 1, transform = 3 })
pcall(require, "crux-monitors")

--hl.monitor({ output = "eDP-1", mode = "1920x1080@144", position = "auto", scale = 1 })

hl.workspace_rule({ workspace = "1", monitor = "DP-2", persistent = true, default = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-2", persistent = true, })
hl.workspace_rule({ workspace = "3", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-2", persistent = true })

--------------------------
---- VERTICAL MONITOR ----
--------------------------

hl.workspace_rule({ workspace = "6", monitor = "DP-1", persistent = true, layout_opts = { direction = "down" } })
hl.workspace_rule({ workspace = "7", monitor = "DP-1", persistent = true, layout_opts = { direction = "down" } })
hl.workspace_rule({ workspace = "8", monitor = "DP-1", persistent = true, layout_opts = { direction = "down" } })
hl.workspace_rule({ workspace = "9", monitor = "DP-1", persistent = true, layout_opts = { direction = "down" } })

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE",               "24")
hl.env("XCURSOR_THEME",              "Oxygen-35-Black-Zion")
hl.env("QT_QPA_PLATFORMTHEME",       "qt6ct")
hl.env("LIBVA_DRIVER_NAME",          "nvidia")
hl.env("XDG_SESSION_TYPE",           "wayland")
hl.env("XDG_SESSION_DESKTOP",        "Hyprland")
hl.env("XDG_CURRENT_DESKTOP",        "Hyprland")
hl.env("GBM_BACKEND",                "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME",  "nvidia")
hl.env("WLR_RENDERER_ALLOW_SOFTWARE","1")

-- hl.env does NOT shell-expand "$PATH" -- it sets it literally. An old line
-- here once replaced PATH with a single real directory for every child
-- process, silently killing every exec-once app on restart. Separately,
-- SDDM's graphical login spawns start-hyprland directly -- it never sources
-- .zshrc, so ~/.local/bin (added at .zshrc:67, where `skwd` lives) was never
-- on PATH for Hyprland or anything it execs, even though it's fine inside
-- any terminal you open (those spawn zsh, which sources .zshrc). This is
-- why a keybind running a ~/.local/bin command did nothing while running it
-- by hand in a terminal worked. Fix: explicitly prepend it here, read via
-- os.getenv and concatenated in Lua (not shell-expanded). Guarded against
-- re-running on every hyprctl reload / hot-reload-on-save, which would
-- otherwise re-read the already-modified PATH and prepend again.
local localBin = os.getenv("HOME") .. "/.local/bin"
local basePath = os.getenv("PATH") or ""
if not basePath:find(localBin, 1, true) then
    hl.env("PATH", localBin .. ":" .. basePath)
end

--------------------
--- LAPTOP ONLY ----
--------------------

--hl.env("AQ_DRM_DEVICES",             "/dev/dri/card0:/dev/dri/card2")


-----------------
---- GENERAL ----
-----------------

hl.config({
    cursor = {
        no_hardware_cursors = true,
    },

    input = {
        kb_layout          = "us",
        kb_variant         = "",
        kb_model           = "",
        kb_options         = "",
        kb_rules           = "",
        numlock_by_default = true,
        follow_mouse       = 1,
        sensitivity        = 0.3,
        touchpad = {
            natural_scroll = false,
        },
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    scrolling = {
        follow_focus             = true,
        follow_min_visible       = 1,
        fullscreen_on_one_column = true,
    },

    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        -- Native-Wayland Minecraft stops answering pings while a modpack loads,
        -- which kept popping the "not responding" terminate/wait dialog.
        enable_anr_dialog        = false,
    },

    ecosystem = {
        no_donation_nag = true,
    },

    debug = {
        disable_logs = false,
    },
}) 

-----------------
---- MODULES ----
-----------------

require("animations")
require("keybinds")
require("windowrules")
require("exec")
require("plugins")

-- This loads crux-generated Hyprland colors.
dofile(os.getenv("HOME") .. "/.config/hypr/crux/crux-colors.lua").apply_theme()

