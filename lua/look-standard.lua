local M = {}

function M.setup(cfg)
    -- access shared settings from config.lua via cfg
    -- e.g. cfg.scale
    hl.config({
        general = {
            gaps_in = cfg.gaps_inner,
            gaps_out = cfg.gaps_outer,
            border_size = 3,
            -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
            resize_on_border = true,
            layout = cfg.layout_global,
        },
        decoration = {
            rounding = cfg.corner_radius,
            rounding_power = 6,
            -- Change transparency of focused and unfocused windows
            active_opacity = 1.0,
            inactive_opacity = 1.0,
            dim_around = 0.8,
            dim_inactive = false,
            dim_strength = 0.4,
            dim_special = 0.8,
            shadow = {
                enabled = true,
                range = 25,
                render_power = 4,
                offset = { 0, 0 },
                scale = 1.0,
                sharp = false,
            },
            blur = {
                enabled = cfg.blur_global,
                size = 5,
                passes = 1,
                vibrancy = 0.1696,
            },
        },
        layout = {
            single_window_aspect_ratio = { 4, 3 },
        },
        cursor = {
            hide_on_key_press = true,
        },
        group = {
            groupbar = {
                enabled = true,
                gradients = true,
                gradient_round_only_edges = false,
                gradient_rounding_power = 4.0,
                gradient_rounding = 20,
                font_family = "Lexend",
                font_size = 14,
                font_weight_active = "bold",
                rounding = cfg.corner_radius,
                round_only_edges = false,
                indicator_height = 0,
                indicator_gap = 0,
                blur = false,
                height = 18,
                keep_upper_gap = true
            },
        },
    })
end

return M
