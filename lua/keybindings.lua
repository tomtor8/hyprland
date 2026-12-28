local funs = require("lua.functions")
local M = {}

function M.setup(cfg)
    -- access shared settings from config.lua via cfg
    -- e.g. cfg.scale

    local home = os.getenv("HOME")
    local terminal = cfg.terminal
    local fileManager = "luciole"
    local ipc = "noctalia msg "
    local mainMod = "SUPER" -- Sets "Windows" key as main modifier

    -- Miscellanenous {{{1
    hl.bind(
        mainMod .. " + Q",
        hl.dsp.window.close(),
        { description = "Close Window" }
    )
    hl.bind(
        mainMod .. " + ALT + X",
        hl.dsp.exec_cmd(
            "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
        ),
        { description = "Exit Hyprland Gracefully" }
    )

    hl.bind("SUPER + TAB", function()
        local layouts = { "scrolling", "dwindle", "master", "monocle" }
        local next_layout

        local workspace = hl.get_active_special_workspace()
            or hl.get_active_workspace()
        if not workspace then
            return
        end

        for i = 1, #layouts do
            if layouts[i] == workspace.tiled_layout then
                next_layout = layouts[i % #layouts + 1]
                goto dispatch
            end
        end

        ::dispatch::
        hl.workspace_rule({
            workspace = workspace.addressable_name,
            layout = next_layout,
        })

        hl.notification.create({
            text = " " .. next_layout,
            timeout = 3000,
            icon = "info",
            color = "#b4befe",
            font_size = 20,
        })
    end)

    -- Apps & Scripts {{{1
    hl.bind(
        mainMod .. " + Return",
        hl.dsp.exec_cmd(terminal),
        { description = "Terminal Kitty" }
    )
    hl.bind(
        mainMod .. " + E",
        hl.dsp.exec_cmd(fileManager),
        { description = "File Manager Strata" }
    )
    hl.bind(
        mainMod .. " + W",
        hl.dsp.exec_cmd("/opt/vivaldi/vivaldi"),
        { description = "Vivaldi Browser" }
    )
    hl.bind(
        mainMod .. " + Space",
        hl.dsp.exec_cmd(home .. "/Projects/fish/other/win-manager-actions.fish"),
        { description = "Hyprland Command Palette" }
    )
    hl.bind(
        mainMod .. " + C",
        hl.dsp.exec_cmd(ipc .. "color-pick"),
        { description = "Color Picker in Fuzzel" }
    )
    hl.bind(
        mainMod .. " + X",
        hl.dsp.exec_cmd(ipc .. "panel-toggle session"),
        { description = "PowerMenu in Noctalia" }
    )

    -- Noctalia Keybindings {{{1
    hl.bind(
        "ALT + Space",
        hl.dsp.exec_cmd("fuzzel --hide-prompt"),
        { description = "Fuzzel Launcher" }
    )
    hl.bind(
        mainMod .. " + V",
        hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard"),
        { description = "Clipboard Manager" }
    )
    hl.bind(
        "ALT + TAB",
        hl.dsp.exec_cmd(ipc .. "window-switcher"),
        { description = "Window Switcher" }
    )
    hl.bind(
        mainMod .. " + N",
        hl.dsp.exec_cmd(ipc .. "panel-toggle noctalia/notes:panel"),
        { description = "Noctalia Notes" }
    )
    -- Switch Layouts
    -- -- hyprctl eval 'hl.config({ general = { layout = "master" } })' for scripting
    -- hl.bind("ALT + SHIFT + M", function()
    --     hl.config({ general = { layout = "master" } })
    -- end)
    --
    -- hl.bind("ALT + SHIFT + D", function()
    --     hl.config({ general = { layout = "dwindle" } })
    -- end)

    -- Focus Windows, {{{1
    hl.bind(mainMod .. " + Left", function()
        local l = funs.get_ws_props("layout")
        if l == "monocle" then
            hl.dispatch(hl.dsp.layout("cycleprev"))
        elseif l == "scrolling" then
            hl.dispatch(hl.dsp.layout("focus l"))
        else
            hl.dispatch(hl.dsp.focus({ direction = "left" }))
        end
    end)

    hl.bind(mainMod .. " + Right", function()
        local l = funs.get_ws_props("layout")
        if l == "monocle" then
            hl.dispatch(hl.dsp.layout("cyclenext"))
        elseif l == "scrolling" then
            hl.dispatch(hl.dsp.layout("focus r"))
        else
            hl.dispatch(hl.dsp.focus({ direction = "right" }))
        end
    end)

    hl.bind(
        mainMod .. " + K",
        hl.dsp.focus({ direction = "up" }),
        { description = "Focus Window Up" }
    )
    hl.bind(
        mainMod .. " + J",
        hl.dsp.focus({ direction = "down" }),
        { description = "Focus Window Down" }
    )

    hl.bind(mainMod .. " + H", function()
        local l = funs.get_ws_props("layout")
        if l == "monocle" then
            hl.dispatch(hl.dsp.layout("cycleprev"))
        elseif l == "scrolling" then
            hl.dispatch(hl.dsp.layout("focus l"))
        else
            hl.dispatch(hl.dsp.focus({ direction = "left" }))
        end
    end)

    hl.bind(mainMod .. " + L", function()
        local l = funs.get_ws_props("layout")
        if l == "monocle" then
            hl.dispatch(hl.dsp.layout("cyclenext"))
        elseif l == "scrolling" then
            hl.dispatch(hl.dsp.layout("focus r"))
        else
            hl.dispatch(hl.dsp.focus({ direction = "right" }))
        end
    end)

    -- Active Workspace Layout Submaps {{{1

    hl.bind(mainMod .. " + A", function()
        hl.dispatch(
            hl.dsp.exec_cmd(
                [[notify-send -i dialog-information -t 5000 "Active WS Layouts" "d - Dwindle\nm - Master\no - Monocle\ns - Scrolling"]]
            )
        )
        hl.dispatch(hl.dsp.submap("active_ws_layouts"))
    end, { description = "Active Workspace Layouts" })
    -- automatically reset the submap using "reset" here
    hl.define_submap("active_ws_layouts", "reset", function()
        local t = {
            -- key: keybind, value: layout, description
            ["m"] = { "master", "Master Layout" },
            ["d"] = { "dwindle", "Dwindle Layout" },
            ["o"] = { "monocle", "Monocle Layout" },
            ["s"] = { "scrolling", "Scrolling Layout" },
        }

        for k, v in pairs(t) do
            hl.bind(k, function()
                hl.workspace_rule({
                    -- get active workspace name
                    workspace = tostring(hl.get_active_workspace().name),
                    layout = v[1],
                    { repeating = false, description = v[2] },
                })
            end)
        end

        hl.bind("escape", hl.dsp.submap("reset"))
    end)

    -- Swap Windows {{{1
    hl.bind(
        mainMod .. " + SHIFT + H",
        hl.dsp.window.swap({ direction = "left" }),
        { description = "Swap Window Left" }
    )
    hl.bind(
        mainMod .. " + SHIFT + L",
        hl.dsp.window.swap({ direction = "right" }),
        { description = "Swap Window Right" }
    )
    hl.bind(
        mainMod .. " + SHIFT + J",
        hl.dsp.window.swap({ direction = "down" }),
        { description = "Swap Window Down" }
    )
    hl.bind(
        mainMod .. " + SHIFT + K",
        hl.dsp.window.swap({ direction = "up" }),
        { description = "Swap Window Up" }
    )

    -- Example: get window class {{{1
    -- hl.bind("SUPER + Y", function()
    --     -- in lambda functions use hl.dispatch()
    --     -- see window selectors at naming conventions in hypr wiki
    --     local win = hl.get_window("class:yazi-scratch")
    --     if win then
    --         hl.dispatch(hl.dsp.exec_cmd("notify-send 'yazi-scratch is active'"))
    --     else
    --         hl.dispatch(hl.dsp.exec_cmd("notify-send 'yazi-scratch NOT active'"))
    --     end
    --
    -- end)

    -- Window groups & tabs {{{1
    hl.bind(
        mainMod .. " + ALT + L",
        hl.dsp.group.next(),
        { description = "Focus Next Window in Group" }
    )
    hl.bind(
        mainMod .. " + ALT + H",
        hl.dsp.group.prev(),
        { description = "Focus Previous Window in Group" }
    )

    -- Focus Workspaces & Move Windows to Workspaces {{{1
    -- Switch workspaces with CTRL + [0-9]
    -- Move active window to a workspace with CTRL + SHIFT + [0-9]
    for i = 1, 10 do
        local key = i % 10 -- 10 maps to key 0
        hl.bind(
            mainMod .. " + " .. key,
            hl.dsp.focus({ workspace = i }),
            { description = "Focus Workspace " .. i }
        )
        hl.bind(
            mainMod .. " + SHIFT + " .. key,
            hl.dsp.window.move({ workspace = i }),
            { description = "Move Window to Workspace " .. i }
        )
        hl.bind(
            mainMod .. " + ALT + SHIFT + " .. key,
            hl.dsp.window.move({ workspace = i, follow = false }),
            { description = "Move Window to Workspace " .. i }
        )
    end

    hl.bind(
        mainMod .. " + SHIFT + down",
        hl.dsp.window.move({ workspace = "+1" }),
        { description = "Move Window to Next Workspace" }
    )

    hl.bind(
        mainMod .. " + SHIFT + up",
        hl.dsp.window.move({ workspace = "-1" }),
        { description = "Move Window to Previous Workspace" }
    )

    hl.bind(
        mainMod .. " + down",
        hl.dsp.focus({ workspace = "+1" }),
        { description = "Focus Workspace Next" }
    )
    hl.bind(
        mainMod .. " + up",
        hl.dsp.focus({ workspace = "-1" }),
        { description = "Focus Workspace Previous" }
    )

    -- Scrolling Layout Binds {{{1

    hl.bind(mainMod .. " + SHIFT + C", function()
        local win = hl.get_active_window()
        if not win then
            return
        end
        local l = funs.get_ws_props("layout")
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
    end)
    hl.bind(mainMod .. " + equal", function()
        local l = funs.get_ws_props("layout")
        local win = hl.get_active_window()
        if not win then
            return
        end
        if win.floating then
            -- 0.1 is 10% of monitor width
            -- increase size of floating win
            local w = funs.width_percents_to_pixels(0.1)
            local h = funs.height_percents_to_pixels(0.1)
            hl.dispatch(hl.dsp.window.resize({ x = w, y = h, relative = true }))
            return
        end
        if l == "scrolling" then
            hl.dispatch(hl.dsp.layout("colresize +0.1"))
        elseif l == "master" then
            -- increase the master width by 10%
            hl.dispatch(hl.dsp.layout("mfact +0.05"))
        else
            return
        end
    end)

    hl.bind(mainMod .. " + minus", function()
        local l = funs.get_ws_props("layout")
        local win = hl.get_active_window()
        if not win then
            return
        end
        if win.floating then
            -- 0.1 is 10% of monitor width
            -- decrease size of floating win
            local w = funs.width_percents_to_pixels(0.1) * -1
            local h = funs.height_percents_to_pixels(0.1) * -1
            hl.dispatch(hl.dsp.window.resize({ x = w, y = h, relative = true }))
            return
        end
        if l == "scrolling" then
            hl.dispatch(hl.dsp.layout("colresize -0.1"))
        elseif l == "master" then
            -- increase the master width by 10%
            hl.dispatch(hl.dsp.layout("mfact -0.05"))
        else
            return
        end
    end)

    hl.bind(mainMod .. " + bracketright", function()
        local l = funs.get_ws_props("layout")
        local win = hl.get_active_window()
        if not win then
            return
        end
        if win.floating then
            -- 0.1 is 10% of monitor width
            -- increase width of floating win
            local w = funs.width_percents_to_pixels(0.1)
            hl.dispatch(hl.dsp.window.resize({ x = w, y = 0, relative = true }))
            return
        end
        if l == "scrolling" then
            hl.dispatch(hl.dsp.layout("consume_or_expel next"))
        elseif l == "master" then
            -- cycle the master orientations
            hl.dispatch(hl.dsp.layout("orientationnext"))
        elseif l == "monocle" then
            hl.dispatch(hl.dsp.layout("cyclenext"))
        elseif l == "dwindle" then
            hl.dispatch(hl.dsp.layout("rotatesplit 90"))
        else
            return
        end
    end)

    hl.bind(mainMod .. " + bracketleft", function()
        local l = funs.get_ws_props("layout")
        local win = hl.get_active_window()
        if not win then
            return
        end
        if win.floating then
            -- 0.1 is 10% of monitor width
            -- decrease width of floating win
            local w = funs.width_percents_to_pixels(0.1) * -1
            hl.dispatch(hl.dsp.window.resize({ x = w, y = 0, relative = true }))
            return
        end
        if l == "scrolling" then
            hl.dispatch(hl.dsp.layout("consume_or_expel prev"))
        elseif l == "master" then
            -- cycle the master orientations
            hl.dispatch(hl.dsp.layout("orientationprev"))
        elseif l == "monocle" then
            hl.dispatch(hl.dsp.layout("cycleprev"))
        elseif l == "dwindle" then
            hl.dispatch(hl.dsp.layout("rotatesplit -90"))
        else
            return
        end
    end)

    hl.bind(mainMod .. " + SHIFT + bracketright", function()
        local l = funs.get_ws_props("layout")
        local win = hl.get_active_window()
        if not win then
            return
        end
        if win.floating then
            -- 0.1 is 10% of monitor width
            -- increase size of floating win
            local h = funs.height_percents_to_pixels(0.1)
            hl.dispatch(hl.dsp.window.resize({ x = 0, y = h, relative = true }))
            return
        end
        if l == "scrolling" then
            hl.dispatch(hl.dsp.layout("swapcol r"))
        else
            return
        end
    end)

    hl.bind(mainMod .. " + SHIFT + bracketleft", function()
        local l = funs.get_ws_props("layout")
        local win = hl.get_active_window()
        if not win then
            return
        end
        if win.floating then
            -- 0.1 is 10% of monitor width
            -- increase size of floating win
            local h = funs.height_percents_to_pixels(0.1) * -1
            hl.dispatch(hl.dsp.window.resize({ x = 0, y = h, relative = true }))
            return
        end
        if l == "scrolling" then
            hl.dispatch(hl.dsp.layout("swapcol l"))
        else
            return
        end
    end)

    -- Scratchpads: Special Workspaces {{{1

    -- move any window to scratchpad magic
    hl.bind(
        mainMod .. " + SHIFT + S",
        hl.dsp.window.move({ workspace = "special:magic", follow = false })
    )
    -- Show/hide the workspace, and any windows on it:
    hl.bind(mainMod .. " + ALT + S", hl.dsp.workspace.toggle_special("magic"))

    hl.bind(mainMod .. " + ALT + E", function()
        if hl.get_window("class:yazi-scratch") then
            hl.dispatch(hl.dsp.workspace.toggle_special("yazi-scratchpad"))
        else
            hl.dispatch(hl.dsp.exec_cmd("foot --app-id yazi-scratch -e yazi"))
        end
    end, { description = "Open Yazi Scratchpad" })

    hl.bind(mainMod .. " + ALT + Return", function()
        if hl.get_window("class:foot-scratch") then
            hl.dispatch(hl.dsp.workspace.toggle_special("foot-scratchpad"))
        else
            hl.dispatch(hl.dsp.exec_cmd("foot --app-id foot-scratch"))
        end
    end, { description = "Open Foot Scratchpad" })

    hl.bind(mainMod .. " + ALT + N", function()
        if hl.get_window("class:note-scratch") then
            hl.dispatch(hl.dsp.workspace.toggle_special("note-scratchpad"))
        else
            hl.dispatch(
                hl.dsp.exec_cmd(
                    "foot --app-id note-scratch -e nvim ~/Documents/scratch/scratchpad.md 2>/dev/null"
                )
            )
        end
    end, { description = "Open Note Scratchpad" })

    hl.bind(mainMod .. " + ALT + B", function()
        if hl.get_window("class:btop-scratch") then
            hl.dispatch(hl.dsp.workspace.toggle_special("btop-scratchpad"))
        else
            hl.dispatch(hl.dsp.exec_cmd("foot --app-id btop-scratch -e btop"))
        end
    end, { description = "Open Btop Scratchpad" })

    hl.bind(
        mainMod .. " + ALT + M",
        hl.dsp.workspace.toggle_special("music-scratchpad"),
        { description = "Open Music Scratchpad" }
    )

    -- Minimize window {{{1
    -- Works only for one window
    hl.bind(mainMod .. " + ALT + Q", function()
        if hl.get_workspace("special:minimized") then
            hl.dispatch(hl.dsp.window.move({
                workspace = hl.get_active_workspace(),
                window = "tag:minimized",
            }))
            hl.dispatch(hl.dsp.window.clear_tags({ window = "tag:minimized" }))
        else
            hl.dispatch(hl.dsp.window.tag({
                tag = "minimized",
                window = hl.get_active_window(),
            }))
            hl.dispatch(hl.dsp.window.move({
                workspace = "special:minimized",
                follow = false,
            }))
        end
    end, { description = "Minimize Single Window" })

    -- Mouse Binds {{{1
    -- Scroll through existing workspaces with mainMod + scroll
    hl.bind(
        mainMod .. " + mouse_down",
        hl.dsp.focus({ workspace = "e+1" }),
        { repeating = false }
    )
    hl.bind(
        mainMod .. " + mouse_up",
        hl.dsp.focus({ workspace = "e-1" }),
        { repeating = false }
    )
    -- hl.bind(
    --     mainMod .. " + mouse_right",
    --     hl.dsp.focus({ direction = "right" }),
    --     { repeating = false }
    -- )
    hl.bind(
        mainMod .. " + mouse_right",
        hl.dsp.layout("swapcol r"),
        { repeating = false }
    )
    hl.bind(
        mainMod .. " + mouse_left",
        hl.dsp.layout("swapcol l"),
        { repeating = false }
    )

    -- Move/resize windows with mainMod + LMB/RMB and dragging
    hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

    -- Multimedia keys {{{1
    hl.bind(
        "XF86AudioRaiseVolume",
        hl.dsp.exec_cmd(ipc .. "volume-up"),
        { locked = true, repeating = true }
    )
    hl.bind(
        "XF86AudioLowerVolume",
        hl.dsp.exec_cmd(ipc .. "volume-down"),
        { locked = true, repeating = true }
    )
    hl.bind(
        "XF86AudioMute",
        hl.dsp.exec_cmd(ipc .. "volume-mute"),
        { locked = true, repeating = true }
    )
    hl.bind(
        "XF86MonBrightnessUp",
        hl.dsp.exec_cmd(ipc .. "brightness-up"),
        { locked = true, repeating = true }
    )
    hl.bind(
        "XF86MonBrightnessDown",
        hl.dsp.exec_cmd(ipc .. "brightness-down"),
        { locked = true, repeating = true }
    )

    hl.bind(
        "XF86AudioNext",
        hl.dsp.exec_cmd(ipc .. "media next"),
        { locked = true }
    )
    hl.bind(
        "XF86AudioPlay",
        hl.dsp.exec_cmd(ipc .. "media toggle"),
        { locked = true }
    )
    hl.bind(
        "XF86AudioPrev",
        hl.dsp.exec_cmd(ipc .. "media previous"),
        { locked = true }
    )

    -- Resize Windows Submaps {{{1
    hl.bind(mainMod .. " + R", function()
        hl.dispatch(
            hl.dsp.exec_cmd(
                [[notify-send -i dialog-information -t 5000 "Resize Window" "h - Left\nj - Down\nk - Up\nl - Right\ni - Expand\nu - Shrink\nEsc - Cancel"]]
            )
        )
        hl.dispatch(hl.dsp.submap("resize"))
    end, { description = "Resize Window Submap" })

    -- Start a submap called "resize".
    hl.define_submap("resize", function()
        -- Set repeating binds for resizing the active window.
        local t = {
            -- key: keybind, values: x and y
            ["l"] = { 40, 0 },
            ["i"] = { 40, 40 },
            ["u"] = { -40, -40 },
            ["h"] = { -40, 0 },
            ["j"] = { 0, 40 },
            ["k"] = { 0, -40 },
        }

        for k, v in pairs(t) do
            hl.bind(
                k,
                hl.dsp.window.resize({ x = v[1], y = v[2], relative = true }),
                { repeating = true }
            )
        end

        -- Use `reset` to go back to the global submap
        hl.bind("escape", hl.dsp.submap("reset"))
    end)

    -- Scripts Submaps {{{1
    hl.bind(mainMod .. " + P", function()
        hl.dispatch(hl.dsp.submap("scripts"))
    end, { description = "Scripts Submap" })

    hl.define_submap("scripts", "reset", function()
        local t = {
            ["d"] = {
                home .. "/Projects/fish/find_files/find-dirs.fish",
                "Find Directory",
            },
            ["m"] = {
                home .. "/Projects/fish/find_files/find-music.fish",
                "Find music files",
            },
            ["p"] = {
                home .. "/Projects/fish/find_files/find-pdfs.fish",
                "Find PDF files",
            },
            ["s"] = {
                home .. "/Projects/fish/find_files/find-scripts.fish",
                "Find script files",
            },
            ["t"] = {
                home .. "/Projects/fish/find_files/find-text-files.fish",
                "Find text files",
            },
            ["o"] = {
                home
                    .. "/.local/share/snippets/scripts/one-liner-to-fuzzel.fish",
                "Oneliners",
            },
            ["z"] = {
                home .. "/.local/share/snippets/scripts/snip-to-fuzzel.fish",
                "Snippets",
            },
            ["w"] = {
                home .. "/Projects/fish/other/buku-fuzzel.fish",
                "Buku Bookmarks",
            },
        }

        for k, v in pairs(t) do
            hl.bind(
                k,
                hl.dsp.exec_cmd(v[1]),
                { repeating = false, description = v[2] }
            )
        end

        -- Use `reset` to go back to the global submap
        hl.bind("escape", hl.dsp.submap("reset"))
    end)
    -- Screenshot Submaps {{{1
    hl.bind(mainMod .. " + S", function()
        -- hl.dispatch(
        --     hl.dsp.exec_cmd(
        --         [[notify-send -i dialog-information -t 5000 "Screenshot" "f - Fullscreen\nl - OCR Keep Lines\no - OCR No Lines\nr - Region"]]
        --     )
        -- )
        hl.dispatch(hl.dsp.submap("screenshots"))
    end, { description = "Screenshots" })
    -- automatically reset the submap using "reset" here
    hl.define_submap("screenshots", "reset", function()
        local t = {
            -- key: keybind, value: screenshot command, description
            ["r"] = { "noctalia msg screenshot-region", "Screenshot Region" },
            ["a"] = { "noctalia msg screenshot-annotate", "Screenshot Annotate" },
            ["f"] = {
                "noctalia msg screenshot-fullscreen",
                "Screenshot Fullscreen",
            },
            ["o"] = {
                home
                    .. "/Projects/fish/ocr_scripts/ocr-screenshot-in-clipboard.fish --strip-newlines",
                "Screenshot to OCR Without Lines",
            },
            ["l"] = {
                home
                    .. "/Projects/fish/ocr_scripts/ocr-screenshot-in-clipboard.fish",
                "Screenshots to OCR Lines Preserved",
            },
        }

        for k, v in pairs(t) do
            hl.bind(
                k,
                hl.dsp.exec_cmd(v[1]),
                { repeating = false, description = v[2] }
            )
        end

        hl.bind("escape", hl.dsp.submap("reset"))
    end)

    -- Noctalia Panels Submaps {{{1
    hl.bind(mainMod .. " + comma", function()
        -- hl.dispatch(
        --     hl.dsp.exec_cmd(
        --         [[notify-send -i dialog-information -t 5000 "Noctalia" "f - Fullscreen\nl - OCR Keep Lines\no - OCR No Lines\nr - Region"]]
        --     )
        -- )
        hl.dispatch(hl.dsp.submap("noctalia"))
    end, { description = "Noctalia Panels" })
    -- automatically reset the submap using "reset" here
    hl.define_submap("noctalia", "reset", function()
        local t = {
            -- key: keybind, value: screenshot command, description
            ["comma"] = {
                ipc .. "panel-toggle control-center",
                "Control Center Panel",
            },
            ["period"] = {
                ipc .. "settings-toggle",
                "Noctalia Settings Panel",
            },
            ["p"] = {
                ipc .. "panel-toggle wallpaper",
                "Noctalia Wallpaper Panel",
            },
            ["m"] = {
                ipc .. "panel-toggle control-center media",
                "Noctalia Media Panel",
            },
            ["a"] = {
                ipc .. "panel-toggle control-center audio",
                "Noctalia Audio Panel",
            },
            ["s"] = {
                ipc .. "panel-toggle control-center system",
                "Noctalia System Panel",
            },
            ["c"] = {
                ipc .. "panel-toggle control-center calendar",
                "Noctalia Calendar Panel",
            },
            ["n"] = {
                ipc .. "panel-toggle control-center notifications",
                "Noctalia Notifications Panel",
            },
            ["t"] = {
                ipc .. "panel-toggle control-center network",
                "Noctalia Network Panel",
            },
            ["r"] = {
                ipc .. "panel-toggle control-center power",
                "Noctalia Power Panel",
            },
            ["b"] = {
                ipc .. "panel-toggle control-center bluetooth",
                "Noctalia Bluetooth Panel",
            },
            ["w"] = {
                ipc .. "panel-toggle control-center weather",
                "Noctalia Weather Panel",
            },
        }

        for k, v in pairs(t) do
            hl.bind(
                k,
                hl.dsp.exec_cmd(v[1]),
                { repeating = false, description = v[2] }
            )
        end

        hl.bind("escape", hl.dsp.submap("reset"))
    end)
    -- Toggles Submaps {{{1
    hl.bind(mainMod .. " + T", function()
        -- hl.dispatch(
        --     hl.dsp.exec_cmd(
        --         [[notify-send -i dialog-information -t 5000 "Toggles" "b - Status Bar\nd - Dwindle Togglesplit\nf - Float\nt - Tabs\nl - Tabs Lock\nm - Maximize\np - Pseudotile\ns - fullscreen"]]
        --     )
        -- )
        hl.dispatch(hl.dsp.submap("toggles"))
    end, { description = "Various Toggles" })

    hl.define_submap("toggles", "reset", function()
        hl.bind(
            "m",
            hl.dsp.window.fullscreen({ action = "toggle", mode = "maximized" }),
            { repeating = false, description = "Maximize Window" }
        )
        hl.bind(
            "s",
            hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }),
            { repeating = false, description = "Fullscreen Window" }
        )
        hl.bind("f", function()
            local win = hl.get_active_window()
            if not win then
                return
            end
            if win.floating then
                hl.dispatch(hl.dsp.window.float({ action = "off" }))
            else
                funs.float_and_resize(0.5, 0.6)
            end
        end, { description = "Float Window" })
        hl.bind("t", hl.dsp.group.toggle(), { description = "Toggle Tabs" })
        hl.bind(
            "l",
            hl.dsp.group.lock({ action = "toggle" }),
            { description = "Tabs Lock" }
        )
        hl.bind(
            "b",
            hl.dsp.exec_cmd(ipc .. "bar-toggle"),
            { description = "Status Bar Toggle" }
        )
        -- Layout Toggles {{{2
        hl.bind("p", hl.dsp.window.pseudo(), { description = "Pseudotile" })
        hl.bind(
            "d",
            hl.dsp.layout("togglesplit"),
            { description = "Split Toggle for Dwindle" }
        )

        hl.bind("escape", hl.dsp.submap("reset"))
    end)

    -- Resize and Float Windows Submaps {{{1
    -- Making Floating Windows and Resizing them
    hl.bind(mainMod .. " + F", function()
        -- hl.dispatch(
        --     hl.dsp.exec_cmd(
        --         [[notify-send -i dialog-information -t 5000 "Floating Window Sizes" "1 - 50x60\n2 - 60x70\n3 - 70x80\n4 - 80x90\n5 - 90x90\n6 - 50x93"]]
        --     )
        -- )
        hl.dispatch(hl.dsp.submap("float_windows"))
    end, { description = "Float and Resize" })
    -- automatically reset the submap using "reset" here
    -- width and height as decimals
    hl.define_submap("float_windows", "reset", function()
        local t = {
            -- key: keybind, values: width and height
            ["1"] = { 0.5, 0.6 },
            ["2"] = { 0.6, 0.7 },
            ["3"] = { 0.7, 0.8 },
            ["4"] = { 0.8, 0.9 },
            ["5"] = { 0.9, 0.9 },
            ["6"] = { 0.5, 0.93 },
        }

        for k, v in pairs(t) do
            hl.bind(k, function()
                funs.float_and_resize(v[1], v[2])
            end, {
                repeating = false,
                description = string.format(
                    "Float and Resize: %s x %s",
                    tostring(v[1]),
                    tostring(v[2])
                ),
            })
        end

        hl.bind("escape", hl.dsp.submap("reset"))
    end)
end

return M
