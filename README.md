# wisteria-nvim

A dark Neovim colorscheme based on the [Wisteria Zed theme](https://github.com/IamAiDN/dotfiles/blob/main/.config/zed/themes/wisteria.json).

## Palette

| Role | Hex |
|---|---|
| Background | `#181622` |
| Surface | `#221f30` |
| Border | `#332e45` |
| Muted | `#6e6885` |
| Text (soft) | `#c9c3d6` |
| Text | `#e6e1f0` |
| Accent | `#9d7cd8` |
| Blue | `#89b4fa` |
| Green | `#95c799` |
| Amber | `#dfb58e` |
| Red | `#eb6f92` |
| Teal | `#8fc4c0` |

## Install (lazy.nvim)

```lua
{
  "mikkurogue/wisteria-nvim",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = false,
    terminal_colors = true,
  },
  config = function(_, opts)
    require("wisteria").setup(opts)
    vim.cmd.colorscheme("wisteria")
  end,
}
```

## Options

```lua
require("wisteria").setup({
  transparent = false,      -- no background
  terminal_colors = true,   -- set vim.g.terminal_color_*
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
    strings = {},
  },
})
vim.cmd.colorscheme("wisteria")
```

## Lualine

The plugin ships a lualine theme at `lua/lualine/themes/wisteria.lua`. Lualine's `theme = "auto"` will pick it up when `vim.g.colors_name == "wisteria"`, or set it explicitly:

```lua
require("lualine").setup({ options = { theme = "wisteria" } })
```
