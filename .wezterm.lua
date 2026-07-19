local wezterm = require 'wezterm'
local act = wezterm.action

local config = {
  -- window_decorations = "NONE",
  hide_tab_bar_if_only_one_tab = true,
  -- font = wezterm.font({
  --   family = "Iosevka",
  --   -- family = "Iosevka Term",
  --   -- weight = "Bold",
  --   -- family = "JetBrains Mono",
  -- }),
  -- front_end = "WebGpu",
  font = wezterm.font_with_fallback({
    { family = "JetBrains Mono" },
    { family = "Noto Sans Arabic" },
  }),
  font_size = 18,

  -- color_scheme = 'Jellybeans',
  -- color_scheme = 'Catppuccin Mocha',

  colors = {
    background = "#000000",
  },

  initial_cols = 100,
  initial_rows = 27,
  window_padding = {
    left = 0,
    right = 0,
    top = 0,
    bottom = 0,
  },

  keys = {
    -- Ctrl+Shift+Enter → horizontal split (top/bottom)
    {
      key = 'Enter',
      mods = 'CTRL',
      action = act.SplitHorizontal { domain = 'CurrentPaneDomain' },
    },
    -- Ctrl+Shift+\ → vertical split (side-by-side)
    {
      key = 'Enter',
      mods = 'CTRL|SHIFT',
      action = act.SplitVertical { domain = 'CurrentPaneDomain' },
    },

    --panes focus
    { key = 'h', mods = 'CTRL', action = act.ActivatePaneDirection 'Left' },
    { key = 'l', mods = 'CTRL', action = act.ActivatePaneDirection 'Right' },
    { key = 'k', mods = 'CTRL', action = act.ActivatePaneDirection 'Up' },
    { key = 'j', mods = 'CTRL', action = act.ActivatePaneDirection 'Down' },

    --panes size adjustment
    { key = "H", mods = "ALT|SHIFT", action = act.AdjustPaneSize({ "Left", 5 }) },
    { key = "L", mods = "ALT|SHIFT", action = act.AdjustPaneSize({ "Right", 5 }) },
    { key = "K", mods = "ALT|SHIFT", action = act.AdjustPaneSize({ "Up", 5 }) },
    { key = "J", mods = "ALT|SHIFT", action = act.AdjustPaneSize({ "Down", 5 }) },
  },
  warn_about_missing_glyphs=false,

}

return config
