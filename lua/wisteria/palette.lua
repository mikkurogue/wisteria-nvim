local M = {}

-- Wisteria palette, derived from the Zed Wisteria theme.
-- https://github.com/IamAiDN/dotfiles/blob/main/.config/zed/themes/wisteria.json

M.colors = {
  bg        = "#181622",
  bg_alt    = "#221f30",
  bg_elev   = "#2d2940",
  bg_sel    = "#3a3550",
  border    = "#332e45",

  muted     = "#6e6885",
  subtle    = "#8f88a3",
  fg_soft   = "#c9c3d6",
  fg        = "#e6e1f0",
  fg_bright = "#f5f1fb",

  accent    = "#9d7cd8", -- focus, cursor, keywords, magenta
  blue      = "#89b4fa", -- links, functions
  green     = "#95c799", -- strings, success
  amber     = "#dfb58e", -- constants, warnings
  red       = "#eb6f92", -- errors
  teal      = "#8fc4c0", -- operators, types

  -- bright variants (from terminal.ansi.bright_*)
  accent_bright = "#bb9ee6",
  blue_bright   = "#adcffb",
  green_bright  = "#b5ddb8",
  amber_bright  = "#edd1ad",
  red_bright    = "#f49bb2",
  teal_bright   = "#b0dedb",

  -- dim variants
  red_dim    = "#b25670",
  green_dim  = "#6f9873",
  amber_dim  = "#ab8969",
  blue_dim   = "#6889be",
  accent_dim = "#765ea4",
  teal_dim   = "#6c9996",

  none = "NONE",
}

return M
