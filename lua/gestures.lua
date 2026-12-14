local current_layout = require("lua.functions").get_layout
local get_width_pixels = require("lua.functions").width_percents_to_pixels
local get_height_pixels = require("lua.functions").height_percents_to_pixels
local float_neat = require("lua.functions").float_and_resize
local M = {}

function M.setup(cfg)
    -- access shared settings from config.lua via cfg
    -- e.g. cfg.scale

    --- Three fingers {{{1
    hl.gesture({
        fingers = 3,
        direction = "right",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            local l = current_layout()
            local is_floating = win.floating
            if is_floating then
                -- 0.1 is 10% of monitor width
                local w = get_width_pixels(0.1)
                hl.dispatch(
                    hl.dsp.window.move({ x = w, y = 0, relative = true })
                )
                return
            end
            if l == "monocle" then
                hl.dispatch(hl.dsp.layout("cyclenext"))
            else
                hl.dispatch(hl.dsp.window.swap({ direction = "right" }))
            end
        end,
    })

    hl.gesture({
        fingers = 3,
        direction = "left",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            local l = current_layout()
            local is_floating = win.floating
            if is_floating then
                -- 0.1 is 10% of monitor width
                local w = get_width_pixels(0.1) * -1
                hl.dispatch(
                    hl.dsp.window.move({ x = w, y = 0, relative = true })
                )
                return
            end
            if l == "monocle" then
                hl.dispatch(hl.dsp.layout("cycleprev"))
            else
                hl.dispatch(hl.dsp.window.swap({ direction = "left" }))
            end
        end,
    })

    hl.gesture({
        fingers = 3,
        direction = "right",
        mods = "ALT",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            local l = current_layout()
            if win.floating then
                return
            end
            if l == "scrolling" then
                hl.dispatch(hl.dsp.layout("swapcol r"))
            else
                return
            end
        end,
    })

    hl.gesture({
        fingers = 3,
        direction = "left",
        mods = "ALT",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            local l = current_layout()
            if win.floating then
                return
            end
            if l == "scrolling" then
                hl.dispatch(hl.dsp.layout("swapcol l"))
            else
                return
            end
        end,
    })

    hl.gesture({
        fingers = 3,
        direction = "up",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            if win.floating then
                -- 0.1 is 10% of monitor height
                local h = get_height_pixels(0.1) * -1
                hl.dispatch(
                    hl.dsp.window.move({ x = 0, y = h, relative = true })
                )
                return
            else
                hl.dispatch(hl.dsp.window.swap({ direction = "up" }))
            end
        end,
    })

    hl.gesture({
        fingers = 3,
        direction = "down",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            if win.floating then
                -- 0.1 is 10% of monitor height
                local h = get_height_pixels(0.1)
                hl.dispatch(
                    hl.dsp.window.move({ x = 0, y = h, relative = true })
                )
                return
            else
                hl.dispatch(hl.dsp.window.swap({ direction = "down" }))
            end
        end,
    })

    -- pinch to center column in scrolling
    hl.gesture({
        fingers = 3,
        direction = "pinch",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            local l = current_layout()
            if win.floating then
                hl.dispatch(hl.dsp.window.center())
                return
            end
            if l == "scrolling" then
                hl.dispatch(hl.dsp.layout("center"))
            elseif l == "master" then
                hl.dispatch(hl.dsp.layout("orientationcenter"))
            else
                return
            end
        end,
    })

    --- Four fingers {{{1

    hl.gesture({
        fingers = 4,
        direction = "left",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            local l = current_layout()
            if win.floating then
                return
            end
            if l == "dwindle" then
                hl.dispatch(hl.dsp.layout("rotatesplit -90"))
            elseif l == "scrolling" then
                hl.dispatch(hl.dsp.layout("move -col"))
            elseif l == "master" then
                hl.dispatch(hl.dsp.layout("orientationprev"))
            elseif l == "monocle" then
                hl.dispatch(hl.dsp.layout("cycleprev"))
            else
                return
            end
        end,
    })

    hl.gesture({
        fingers = 4,
        direction = "right",
        action = function()
            local l = current_layout()
            local win = hl.get_active_window()
            if not win then
                if l == "scrolling" then
                    hl.dispatch(hl.dsp.layout("move -col"))
                end
                return
            end
            if win.floating then
                return
            end
            if l == "dwindle" then
                hl.dispatch(hl.dsp.layout("rotatesplit 90"))
            elseif l == "scrolling" then
                hl.dispatch(hl.dsp.layout("move +col"))
            elseif l == "master" then
                hl.dispatch(hl.dsp.layout("orientationnext"))
            elseif l == "monocle" then
                hl.dispatch(hl.dsp.layout("cyclenext"))
            else
                return
            end
        end,
    })

    hl.gesture({
        fingers = 4,
        direction = "pinch",
        action = function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            if win.floating then
                hl.dispatch(hl.dsp.window.float({ action = "off" }))
            else
                float_neat(0.5, 0.6)
            end
        end,
    })

    hl.gesture({
        fingers = 4,
        direction = "vertical",
        action = "workspace",
    })
end

return M
