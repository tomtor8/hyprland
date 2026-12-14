local M = {}

---Make floating and resize active window
---If already floating, just resize window
---@param width_perc integer Window width 0.1-1.0
---@param height_perc integer Window width 0.1-1.0
---@return nil
function M.float_and_resize(width_perc, height_perc)
    local win = hl.get_active_window()
    if not win then
        return
    end -- Guard clause: exit early if no window is focused
    local mon = hl.get_active_monitor() or {}
    local scale = mon.scale or 1.5
    -- Calculate dimensions (with safe fallbacks and integer conversion)
    local width = mon.width and math.floor((mon.width * width_perc) / scale)
        or 1000
    local height = mon.height and math.floor((mon.height * height_perc) / scale)
        or 800
    -- Enable floating only if it's currently tiled
    if not win.floating then
        hl.dispatch(hl.dsp.window.float({ action = "on" }))
    end
    -- Perform common actions once
    hl.dispatch(hl.dsp.window.resize({ x = width, y = height }))
    hl.dispatch(hl.dsp.window.center())
end

--- Get pixels from percentages of a monitor width
---@param width_perc integer Window width 0.1-1.0
--- @return integer|nil
function M.width_percents_to_pixels(width_perc)
    local win = hl.get_active_window()
    if not win then
        return
    end -- Guard clause: exit early if no window is focused
    local mon = hl.get_active_monitor() or {}
    local scale = mon.scale or 1.5
    local width = mon.width and math.floor((mon.width * width_perc) / scale) or 0
        return width
end

--- Get pixels from percentages of a monitor height
---@param height_perc integer Window width 0.1-1.0
--- @return integer|nil
function M.height_percents_to_pixels(height_perc)
    local win = hl.get_active_window()
    if not win then
        return
    end -- Guard clause: exit early if no window is focused
    local mon = hl.get_active_monitor() or {}
    local scale = mon.scale or 1.5
    local height = mon.height and math.floor((mon.height * height_perc) / scale) or 0
        return height
end

---Get workspace property as string
---@param prop string Property name, e.g. id, layout
---@return string|nil
function M.get_ws_props(prop)
    local ws = hl.get_active_workspace()
    if not ws then
        return ""
    end
    if prop == "id" then
        return tostring(ws.id) or ""
    elseif prop == "layout" then
        return ws.tiled_layout or ""
    end
end

---@param bind_table table<HL.LayoutNamespace, HL.Dispatcher>
---@return fun()
function M.layout_bind(bind_table)
    return function()
        local workspace = hl.get_active_special_workspace()
            or hl.get_active_workspace()
        if not workspace then
            return
        end

        local layout = workspace.tiled_layout

        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end

-- USAGE of the previous function
-- hl.bind("SUPER + A", layout_bind({
--     scrolling = hl.dsp.layout("swapcol l"),  -- Scrolling: swap column with left one
--     dwindle   = hl.dsp.layout("swapsplit"),  -- Dwindle: swap window split
--     monocle   = hl.dsp.layout("cycleprev"),  -- Monocle and master: cycle prev window
--     master    = hl.dsp.layout("cycleprev"),
-- }))
--
-- hl.bind("SUPER + D", layout_bind({
--     scrolling = hl.dsp.layout("swapcol r"),   -- Scrolling: swap column with right one
--     dwindle   = hl.dsp.layout("togglesplit"), -- Dwindle: toggle window split
--     monocle   = hl.dsp.layout("cyclenext"),   -- Monocle and master: cycle next window
--     master    = hl.dsp.layout("cyclenext"),
-- }))

---Get workspace layout as string
---@return string|nil
function M.get_layout()
        local workspace = hl.get_active_special_workspace()
            or hl.get_active_workspace()
        if not workspace then
            return
        end

        local layout = workspace.tiled_layout
        return layout
    end
return M
