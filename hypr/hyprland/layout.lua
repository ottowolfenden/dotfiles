local h = require("helpers")

hl.config({
    general = { layout = "master" },
    dwindle = { preserve_split = true },
    master = { new_status = "slave", mfact = 0.6 }
})

hl.on("window.open", function(w)
    if not w then return end
    local scr_width = hl.get_active_monitor().mode.width
    if
        hl.get_cursor_pos().x < hl.get_config("master.mfact") * scr_width
        and hl.get_active_window().stable_id == w.stable_id
    then
        hl.dispatch(hl.dsp.layout("swapwithmaster"))
    end
end)

h.binds({
    ["SUPER + comma"] = { hl.dsp.layout("rollprev"), { repeating = true } },
    ["SUPER + period"] = { hl.dsp.layout("rollnext"), { repeating = true } }
})
