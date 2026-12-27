local h = require("helpers")

local qs_binds = {
    ["SUPER + slash"] = hl.dsp.layout("togglesplit"),
    ["SUPER + mouse:272"] = { hl.dsp.window.drag(), { mouse = true } },
    ["SUPER + mouse:273"] = { hl.dsp.window.resize(), { mouse = true } },
    ["SUPER + SHIFT + mouse:272"] = { hl.dsp.window.resize(), { mouse = true } },
    ["SUPER + M"] = hl.dsp.window.move({ monitor = "+1", follow = true }),
    ["F11"] = function()
        if hl.get_active_window().class == "anki" then
            h.press_key(nil, "F11")
        else
            hl.dispatch(hl.dsp.window.fullscreen_state({ internal = 0, client = 2, action = "toggle" }))
        end
    end,
    ["SUPER + F11"] = hl.dsp.window.fullscreen_state({ internal = 3, client = 3, action = "toggle" }),
    [{ "SUPER + mouse:274", "SUPER + W" }] = { hl.dsp.window.close(), { repeating = true } },
    ["SUPER + SHIFT + CTRL + W"] = function()
        local a_w = hl.get_active_workspace()
        if not a_w then return end
        for _, w in ipairs(hl.get_workspace_windows(a_w)) do
            hl.dispatch(hl.dsp.window.close({ window = w }))
        end
    end,
    ["SUPER + SHIFT + P"] = function()
        local w = hl.get_active_window()
        if not w then return end
        if not w.floating or w.pinned then hl.dispatch(hl.dsp.window.float()) end
        hl.dispatch(hl.dsp.window.pin())
    end
}

for _, d in ipairs({ "right", "left", "up", "down" }) do
    qs_binds["SUPER + " .. d] = hl.dsp.focus({ direction = d })
    qs_binds["SUPER + SHIFT + " .. d] = hl.dsp.window.swap({ direction = d })
end

local binds = {
    ["SUPER + SHIFT + S"] = hl.dsp.exec_cmd("~/dotfiles/scripts/screenshot.sh region"),
    [{ "Print", "XF86SelectiveScreenshot" }] = hl.dsp.exec_cmd("~/dotfiles/scripts/screenshot.sh"),
    ["SUPER + SHIFT + I"] = function() hl.notification.create({ text = hl.get_active_window().title, timeout = 5000 }) end
}

for mouse, key in pairs({ ["mouse_up"] = "equal", ["mouse_down"] = "minus" }) do
    binds["CTRL + " .. mouse] = { function()
        local w = hl.get_active_window()
        if not w or w.class ~= "kitty" then return end
        h.press_key("CTRL", key)
    end, { non_consuming = true } }
end

h.qs_binds(qs_binds)
h.binds(binds)

h.window_rules({
    {
        match = {
            class = "^$",
            title = "^$",
            xwayland = true,
            float = true,
            fullscreen = false,
            pin = false
        },
        no_focus = true
    },
    {
        match = { class = ".*__interval-timer_-Default" },
        size = { 400, 400 },
        move = { "monitor_w - 400 - " .. spacing, "monitor_h - 400 - 66 - " .. spacing },
        float = true
    },
    { match = { class = "[Tt]hunar", title = "Rename.*" },           float = true },
    { match = { title = "about:blank.*|MathJax Equation Source.*" }, size = { 1000, 700 }, float = true },
    { match = { class = "anki", title = "Choose Note Type" },        size = { 200, 300 },  center = true },
    { match = { class = "anki", title = "Profiles" },                size = { 450, 350 },  pseudo = true }
})

local no_fullscreen_classes = { "helium", "xdg-desktop-portal-gtk", "chromium", "firefox", "anki" }

hl.on("window.open", function(w)
    hl.timer(function()
        local a_w = hl.get_active_window()
        if not a_w or w.address ~= a_w.address then
            hl.dispatch(hl.dsp.focus({ window = w }))
        end
        if w.class == "anki" then
            if w.title:sub(- #" - Anki") == " - Anki" then
                hl.dispatch(hl.dsp.window.fullscreen_state({
                    internal = 0,
                    client = 1,
                    action = "set",
                    window = w
                }))
                hl.timer(function() h.press_key(nil, "F11") end, { timeout = 700, type = "oneshot" })
            end
            return
        end
        if
            not h.arr_includes(no_fullscreen_classes, w.class) and
            not h.starts_with(w.class, "chrome-") or
            h.starts_with(w.class, "chrome-www.youtube.com__-Default")
        then
            hl.dispatch(hl.dsp.window.fullscreen_state({
                internal = 0,
                client = 2,
                action = "set",
                window = w
            }))
        end
    end, { timeout = 1, type = "oneshot" })
end)
