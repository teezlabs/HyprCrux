hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE PATH")
    hl.exec_cmd("qs -c crux --log-rules qt.qpa.wayland.textinput.warning=false")
    hl.exec_cmd("pypr")
    hl.exec_cmd("hyprpm reload")
    -- XWayland lists the vertical DP-1 first, so Proton games size to it.
    hl.exec_cmd("sleep 3 && xrandr --output DP-2 --primary")
end)
