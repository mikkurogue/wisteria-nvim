-- Lualine theme for Wisteria.
-- Designed for lualine's `theme = "auto"` or explicit `theme = "wisteria"`.

local p = require("wisteria.palette").colors

local wisteria = {
  normal = {
    a = { fg = p.bg, bg = p.accent, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_sel },
    c = { fg = p.fg_soft, bg = p.bg_alt },
  },
  insert = {
    a = { fg = p.bg, bg = p.blue, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_sel },
    c = { fg = p.fg_soft, bg = p.bg_alt },
  },
  visual = {
    a = { fg = p.bg, bg = p.teal, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_sel },
    c = { fg = p.fg_soft, bg = p.bg_alt },
  },
  replace = {
    a = { fg = p.bg, bg = p.red, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_sel },
    c = { fg = p.fg_soft, bg = p.bg_alt },
  },
  command = {
    a = { fg = p.bg, bg = p.amber, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_sel },
    c = { fg = p.fg_soft, bg = p.bg_alt },
  },
  terminal = {
    a = { fg = p.bg, bg = p.green, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_sel },
    c = { fg = p.fg_soft, bg = p.bg_alt },
  },
  inactive = {
    a = { fg = p.muted, bg = p.bg_alt },
    b = { fg = p.muted, bg = p.bg_alt },
    c = { fg = p.muted, bg = p.bg_alt },
  },
}

return wisteria
