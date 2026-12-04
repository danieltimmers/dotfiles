-- Pull in the wezterm API
-- note: REQUIRED
local wezterm = require("wezterm")

-- Install plugins
local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")

-- This will hold the configuration.
-- note: REQUIRED
local config = wezterm.config_builder()

-- *** WEZTERM Configuration ***
config.initial_cols = 120
config.initial_rows = 28
config.font = wezterm.font("FiraCode Nerd Font Mono")
config.font_size = 12
--config.color_scheme = 'Tokyo Night Moon'
config.color_scheme = "AdventureTime"
config.colors = { background = "#1e1e2e" }

-- *** Plugins Configuration ***
local logname = os.getenv("LOGNAME")
local function checkDir(x)
    if x == "home" then
        x = "🏠"
    elseif x == logname then
        x = "~"
    end
    return x
end

tabline.setup({
	options = 
        {
            theme = "AdventureTime", 
            theme_overrides = 
            {
                tab = 
                {
                    active =         { bg = "#f5a97f", fg = "#181926" },
                    inactive =       { fg = "#f5a97f", bg = "#181926" },
                    inactive_hover = { bg = "#ed8796", fg = "#181926" },
                },
            },
        },

        sections = 
        { 
            tab_active = 
            {
                'index',
                {'parentparent', fmt = checkDir, padding = 0 },
                '/',
                {'parent',       fmt = checkDir, padding = 0 },
                '/',
                { 'cwd',         fmt = checkDir, padding = { left = 0, right = 1 }},
                { 'zoomed', padding = 0 },
            },
            tab_inactive = 
            {
                'index',
                { 'parent', max_length = 3, padding = 0 },
                '/',
                { 'cwd', padding = { left = 0, right = 1 }},
                { 'zoomed', padding = 0 },
            },
        },
})

-- Enable Plugins
tabline.apply_to_config(config)

-- Finally, return the configuration to wezterm:
-- note: REQUIRED
return config
