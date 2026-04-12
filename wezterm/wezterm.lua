-- WezTerm Configuration
-- Docs: https://wezfurlong.org/wezterm/

local wezterm = require 'wezterm'

local config = wezterm.config_builder()

function scheme_for_appearance(appearance)
  if appearance:find "Dark" then
    return "Catppuccin Mocha"
  else
    return "Catppuccin Latte"
  end
end

-- Theme
config.color_scheme = scheme_for_appearance(wezterm.gui.get_appearance())
config.window_background_opacity = 0.92

-- Font
config.font = wezterm.font 'JetBrains Mono'
config.font_size = 12.0

-- Window
config.window_padding = {
  left = 8,
  right = 8,
  top = 4,
  bottom = 4,
}

-- Cursor
config.default_cursor_style = 'BlinkingBlock'
config.cursor_blink_rate = 500

-- Tab bar
config.hide_tab_bar_if_only_one_tab = false

-- Key bindings
config.keys = {
  {
    key = 'Enter',
    mods = 'SUPER',
    action = wezterm.action.ToggleFullScreen,
  },
}

-- Wayland
config.enable_wayland = true
config.window_decorations = "NONE"

return config
