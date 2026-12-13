-- Load Local Settings {{{1
local cfg = require("lua.config")

-- Monitors {{{1
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = cfg.scale,
})

-- Autostart {{{1
hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/scripts/restart-hyprland-portals.fish")
    hl.exec_cmd("noctalia")
end)

-- Environment variables {{{1
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "28")
hl.env("HYPRCURSOR_SIZE", "28")

-- Permissions {{{1
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-- Look {{{1
-- Dynamically require the theme module based on cfg.theme
local theme_module = "lua.colors-" .. cfg.theme
local ok, theme = pcall(require, theme_module)

if ok and type(theme.setup) == "function" then
    theme.setup(cfg)
else
    require("lua.colors-pastel").setup(cfg) --default fallback
end

require("lua.look-standard").setup(cfg)
require("lua.animations").setup(cfg)

-- Layouts config {{{1
require("lua.layouts").setup(cfg)

-- Miscellaneous {{{1
hl.config({
    misc = {
        force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
        middle_click_paste = false,
        enable_swallow = false,
        swallow_regex = "^(foot|kitty)$",
        font_family = "Lexend",
    },
})

-- Keyboard, mouse, trackpad {{{1
hl.config({
    input = {
        kb_layout = "us,sk,es,hu",
        kb_variant = "",
        kb_model = "",
        kb_options = "grp:shifts_toggle,caps:escape",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
        touchpad = {
            natural_scroll = true,
        },
    },

    gestures = {
        workspace_swipe_cancel_ratio = 0.1,
        -- workspace_swipe_min_speed_to_force = 10
    },
})

hl.gesture({
    fingers = 4,
    direction = "vertical",
    action = "workspace",
})

hl.gesture({
    fingers = 3,
    direction = "right",
    action = function()
        hl.dispatch(hl.dsp.window.swap({ direction = "right" }))
    end,
})

hl.gesture({
    fingers = 3,
    direction = "left",
    action = function()
        hl.dispatch(hl.dsp.window.swap({ direction = "left" }))
    end,
})

hl.gesture({
    fingers = 3,
    direction = "up",
    action = function()
        hl.dispatch(hl.dsp.window.swap({ direction = "up" }))
    end,
})

hl.gesture({
    fingers = 3,
    direction = "down",
    action = function()
        hl.dispatch(hl.dsp.window.swap({ direction = "down" }))
    end,
})

hl.gesture({
    -- 2..9
    fingers = 4,
    -- up|down|left|righ
    direction = "left",
    action = function()
        hl.exec_cmd("noctalia msg bar-toggle")
    end,
})

hl.gesture({
    -- 2..9
    fingers = 4,
    -- up|down|left|righ
    direction = "right",
    action = function()
        hl.exec_cmd("noctalia msg panel-toggle control-center")
    end,
})

hl.gesture({
    -- 2..9
    fingers = 4,
    -- up|down|left|righ
    direction = "pinch",
    action = function()
        hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    end,
})

hl.gesture({
    -- 2..9
    fingers = 3,
    -- up|down|left|righ
    direction = "pinch",
    action = function()
        hl.dispatch(hl.dsp.window.center())
    end,
})
-- Keybindings {{{1
require("lua.keybindings").setup(cfg)

-- Window and Workspace rules {{{1
require("lua.rules").setup(cfg)
