local h = require("helpers")

hl.config({
    general = { layout = "master" },
    dwindle = { preserve_split = true },
    master = { new_status = "slave", mfact = 0.6 }
})

h.binds({
    ["SUPER + comma"] = { hl.dsp.layout("rollprev"), { repeating = true } },
    ["SUPER + period"] = { hl.dsp.layout("rollnext"), { repeating = true } },
    ["SUPER + SHIFT + M"] = function()
        hl.config({
            general = {
                layout = hl.get_config("general.layout") == "master" and "dwindle" or "master"
            }
        })
    end
})
