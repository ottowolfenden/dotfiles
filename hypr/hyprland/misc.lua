local h = require("helpers")

h.binds({
    ["XF86AudioNext"] = { hl.dsp.exec_cmd("playerctl next"), { locked = true } },
    [{ "XF86AudioPause", "XF86AudioPlay" }] = { hl.dsp.exec_cmd("playerctl play-pause"), { locked = true } },
    ["XF86AudioPrev"] = { hl.dsp.exec_cmd("playerctl previous"), { locked = true } },
    ["SUPER + space"] = { hl.dsp.exec_cmd("~/dotfiles/scripts/keyboard-backlight.sh"), { locked = true } },
    ["XF86AudioMicMute"] = { hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true } },
    ["SUPER + ALT + I"] = { hl.plugin.darkwindow.dsp_shade({ shader = "invert", fade_in_speed = 1, fade_out_speed = 1 }) },
    ["SUPER + H"] = { function()
        hl.bind("mouse:275", hl.dsp.focus({ workspace = "r-1" }))
        hl.bind("mouse:276", hl.dsp.focus({ workspace = "r+1" }))
    end },
    ["SUPER + SHIFT + H"] = { function()
        hl.unbind("mouse:275")
        hl.unbind("mouse:276")
    end }
})


h.gestures((function()
    local t = {}
    for _, d in ipairs { "pinchin", "pinchout" } do
        t[#t + 1] = {
            fingers = 2,
            direction = d,
            mods = "SUPER",
            action = "cursorZoom",
            mode = "live"
        }
    end
    return t
end)())


hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        focus_on_activate = true
    },
    plugin = { darkwindow = { load_shaders = "invert" } },
    xwayland = { force_zero_scaling = true, use_nearest_neighbor = false }
})
