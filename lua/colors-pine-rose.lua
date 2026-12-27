local M = {}

function M.setup(cfg)
    -- access shared settings from config.lua via cfg
    -- e.g. cfg.scale
    hl.config({
        general = {
            col = {
                active_border = "rgba(908caaff)",
                inactive_border = "rgba(26233add)", -- Overlay
            },
        },
        decoration = {
            shadow = {
                color = "rgba(16141fee)", -- Base (non-current window)
            },
        },
        group = {
            col = {
                border_active = "rgba(908caaff)",
                border_inactive = "rgba(26233add)", -- Overlay
                border_locked_active = "rgba(ebbcbaaa)", -- Rose
                border_locked_inactive = "rgba(f6c177aa)", -- Gold
            },
            groupbar = {
                text_color = "rgba(ebbcbaff)", -- Rose
                text_color_inactive = "rgba(908caaff)", -- Subtle
                col = {
                    active = "rgba(26233aff)", -- Overlay
                    inactive = "rgba(1f1d2ecc)", -- Surface
                    locked_active = "rgba(26233aff)", -- Overlay
                    locked_inactive = "rgba(1f1d2eff)", -- Surface
                },
            },
        },
    })
end

return M
