-- Load Local Settings {{{1
local cfg = require("lua.config")

-- Monitors {{{1
-- hyprctl monitors, find description: LG....
hl.monitor({
    output = "desc:LG Electronics LG Ultra HD 0x0000864D",
    mode = "preferred",
    position = "auto",
    scale = cfg.lg_scale,
})

-- HP16 scale
hl.monitor({
    output = "desc:AU Optronics 0xDD95",
    mode = "preferred",
    position = "auto",
    scale = cfg.hp16_scale,
})

-- HP13 scale
hl.monitor({
    output = "desc:AU Optronics 0x422D",
    mode = "preferred",
    position = "auto",
    scale = cfg.hp13_scale,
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

--- Gestures {{{1
require("lua.gestures").setup(cfg)

-- Keybindings {{{1
require("lua.keybindings").setup(cfg)

-- Window and Workspace rules {{{1
require("lua.rules").setup(cfg)
