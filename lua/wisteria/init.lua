local palette = require("wisteria.palette")

local M = {}

M.defaults = {
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
    strings = {},
  },
}

M.config = vim.deepcopy(M.defaults)

local function hi(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

local function with_style(spec, style)
  if not style then
    return spec
  end
  for k, v in pairs(style) do
    spec[k] = v
  end
  return spec
end

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

function M.load(opts)
  if opts then
    M.setup(opts)
  end

  local c = palette.colors
  local cfg = M.config
  local bg = cfg.transparent and c.none or c.bg
  local bg_alt = cfg.transparent and c.none or c.bg_alt
  local bg_gutter = cfg.transparent and c.none or c.bg

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "wisteria"

  if cfg.terminal_colors then
    vim.g.terminal_color_0  = c.border
    vim.g.terminal_color_1  = c.red
    vim.g.terminal_color_2  = c.green
    vim.g.terminal_color_3  = c.amber
    vim.g.terminal_color_4  = c.blue
    vim.g.terminal_color_5  = c.accent
    vim.g.terminal_color_6  = c.teal
    vim.g.terminal_color_7  = c.fg_soft
    vim.g.terminal_color_8  = c.muted
    vim.g.terminal_color_9  = c.red_bright
    vim.g.terminal_color_10 = c.green_bright
    vim.g.terminal_color_11 = c.amber_bright
    vim.g.terminal_color_12 = c.blue_bright
    vim.g.terminal_color_13 = c.accent_bright
    vim.g.terminal_color_14 = c.teal_bright
    vim.g.terminal_color_15 = c.fg_bright
  end

  -- Editor UI
  hi("Normal",       { fg = c.fg, bg = bg })
  hi("NormalNC",     { fg = c.fg, bg = bg })
  hi("NormalFloat",  { fg = c.fg, bg = c.bg_alt })
  hi("FloatBorder",  { fg = c.border, bg = c.bg_alt })
  hi("FloatTitle",   { fg = c.accent, bg = c.bg_alt, bold = true })
  hi("WinSeparator", { fg = c.border, bg = c.none })
  hi("VertSplit",    { link = "WinSeparator" })
  hi("Cursor",       { fg = c.bg, bg = c.accent })
  hi("lCursor",      { link = "Cursor" })
  hi("CursorIM",     { link = "Cursor" })
  hi("TermCursor",   { fg = c.bg, bg = c.accent })
  hi("TermCursorNC", { fg = c.bg, bg = c.muted })
  hi("CursorLine",   { bg = c.bg_alt })
  hi("CursorColumn", { link = "CursorLine" })
  hi("ColorColumn",  { bg = c.bg_alt })
  hi("LineNr",       { fg = c.muted, bg = bg_gutter })
  hi("CursorLineNr", { fg = c.accent, bg = bg_gutter, bold = true })
  hi("SignColumn",   { fg = c.muted, bg = bg_gutter })
  hi("FoldColumn",   { fg = c.muted, bg = bg_gutter })
  hi("Folded",       { fg = c.subtle, bg = c.bg_alt })
  hi("NonText",      { fg = c.muted })
  hi("SpecialKey",   { fg = c.muted })
  hi("Whitespace",   { fg = c.border })
  hi("EndOfBuffer",  { fg = c.bg })
  hi("MatchParen",   { fg = c.amber, bold = true, underline = true })
  hi("Visual",       { bg = "#3a3555" })
  hi("VisualNOS",    { link = "Visual" })
  hi("Search",       { fg = c.bg, bg = c.amber })
  hi("IncSearch",    { fg = c.bg, bg = c.accent, bold = true })
  hi("CurSearch",    { link = "IncSearch" })
  hi("Substitute",   { fg = c.bg, bg = c.red })
  hi("Pmenu",        { fg = c.fg, bg = c.bg_alt })
  hi("PmenuSel",     { fg = c.fg, bg = c.bg_sel, bold = true })
  hi("PmenuSbar",    { bg = c.bg_elev })
  hi("PmenuThumb",   { bg = c.muted })
  hi("StatusLine",   { fg = c.fg_soft, bg = c.bg_alt })
  hi("StatusLineNC", { fg = c.muted, bg = c.bg_alt })
  hi("TabLine",      { fg = c.muted, bg = bg })
  hi("TabLineSel",   { fg = c.fg, bg = c.bg_alt, bold = true })
  hi("TabLineFill",  { bg = bg })
  hi("WinBar",       { fg = c.fg_soft, bg = bg })
  hi("WinBarNC",     { fg = c.muted, bg = bg })
  hi("Directory",    { fg = c.blue, bold = true })
  hi("Title",        { fg = c.accent, bold = true })
  hi("Question",     { fg = c.blue })
  hi("MoreMsg",      { fg = c.green })
  hi("ModeMsg",      { fg = c.fg_soft, bold = true })
  hi("WarningMsg",   { fg = c.amber })
  hi("ErrorMsg",     { fg = c.red, bold = true })
  hi("Conceal",      { fg = c.muted })
  hi("SpellBad",     { undercurl = true, sp = c.red })
  hi("SpellCap",     { undercurl = true, sp = c.amber })
  hi("SpellLocal",   { undercurl = true, sp = c.teal })
  hi("SpellRare",    { undercurl = true, sp = c.accent })
  hi("QuickFixLine", { bg = c.bg_alt, bold = true })
  hi("WildMenu",     { fg = c.bg, bg = c.accent })

  -- Diff
  hi("DiffAdd",    { bg = "#24302a" })
  hi("DiffChange", { bg = "#2a2a22" })
  hi("DiffDelete", { fg = c.red_dim, bg = "#302028" })
  hi("DiffText",   { bg = "#3a3a2a", bold = true })
  hi("Added",      { fg = c.green })
  hi("Changed",    { fg = c.amber })
  hi("Removed",    { fg = c.red })

  -- Syntax (traditional)
  hi("Comment",        with_style({ fg = c.muted }, cfg.styles.comments))
  hi("Constant",       { fg = c.amber })
  hi("String",         with_style({ fg = c.green }, cfg.styles.strings))
  hi("Character",      { fg = c.green })
  hi("Number",         { fg = c.amber })
  hi("Boolean",        { fg = c.amber })
  hi("Float",          { fg = c.amber })
  hi("Identifier",     with_style({ fg = c.fg }, cfg.styles.variables))
  hi("Function",       with_style({ fg = c.blue }, cfg.styles.functions))
  hi("Statement",      { fg = c.accent })
  hi("Conditional",    with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("Repeat",         with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("Label",          { fg = c.accent })
  hi("Operator",       { fg = c.teal })
  hi("Keyword",        with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("Exception",      { fg = c.accent })
  hi("PreProc",        { fg = c.accent })
  hi("Include",        { fg = c.accent })
  hi("Define",         { fg = c.accent })
  hi("Macro",          { fg = c.accent })
  hi("Type",           { fg = c.teal })
  hi("StorageClass",   { fg = c.accent })
  hi("Structure",      { fg = c.teal })
  hi("Typedef",        { fg = c.teal })
  hi("Special",        { fg = c.teal })
  hi("SpecialChar",    { fg = c.amber })
  hi("Tag",            { fg = c.accent })
  hi("Delimiter",      { fg = c.fg_soft })
  hi("SpecialComment", { fg = c.subtle, italic = true })
  hi("Debug",          { fg = c.red })
  hi("Underlined",     { fg = c.blue, underline = true })
  hi("Ignore",         { fg = c.muted })
  hi("Error",          { fg = c.red })
  hi("Todo",           { fg = c.bg, bg = c.amber, bold = true })

  -- Diagnostics
  hi("DiagnosticError",          { fg = c.red })
  hi("DiagnosticWarn",           { fg = c.amber })
  hi("DiagnosticInfo",           { fg = c.blue })
  hi("DiagnosticHint",           { fg = c.teal })
  hi("DiagnosticOk",             { fg = c.green })
  hi("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
  hi("DiagnosticUnderlineWarn",  { undercurl = true, sp = c.amber })
  hi("DiagnosticUnderlineInfo",  { undercurl = true, sp = c.blue })
  hi("DiagnosticUnderlineHint",  { undercurl = true, sp = c.teal })
  hi("DiagnosticUnderlineOk",    { undercurl = true, sp = c.green })
  hi("DiagnosticVirtualTextError", { fg = c.red, bg = "#2d2028" })
  hi("DiagnosticVirtualTextWarn",  { fg = c.amber, bg = "#2d2820" })
  hi("DiagnosticVirtualTextInfo",  { fg = c.blue, bg = "#202838" })
  hi("DiagnosticVirtualTextHint",  { fg = c.teal, bg = "#202d2d" })
  hi("DiagnosticSignError", { link = "DiagnosticError" })
  hi("DiagnosticSignWarn",  { link = "DiagnosticWarn" })
  hi("DiagnosticSignInfo",  { link = "DiagnosticInfo" })
  hi("DiagnosticSignHint",  { link = "DiagnosticHint" })

  -- LSP
  hi("LspReferenceText",  { bg = c.bg_elev })
  hi("LspReferenceRead",  { bg = c.bg_elev })
  hi("LspReferenceWrite", { bg = c.bg_elev, underline = true, sp = c.accent })
  hi("LspSignatureActiveParameter", { fg = c.amber, bold = true })
  hi("LspInlayHint", { fg = c.muted, bg = "#201d2b" })
  hi("LspCodeLens",  { fg = c.muted })

  -- Treesitter (modern @ captures; link to sane defaults where possible)
  hi("@variable",           with_style({ fg = c.fg }, cfg.styles.variables))
  hi("@variable.builtin",   { fg = c.accent })
  hi("@variable.parameter", { fg = c.fg_soft })
  hi("@variable.member",    { fg = c.blue })
  hi("@constant",           { fg = c.amber })
  hi("@constant.builtin",   { fg = c.amber })
  hi("@constant.macro",     { fg = c.amber })
  hi("@module",             { fg = c.teal })
  hi("@module.builtin",     { fg = c.teal })
  hi("@label",              { fg = c.accent })
  hi("@string",             with_style({ fg = c.green }, cfg.styles.strings))
  hi("@string.documentation", { fg = c.subtle })
  hi("@string.regexp",      { fg = c.amber })
  hi("@string.escape",      { fg = c.amber })
  hi("@string.special",     { fg = c.amber })
  hi("@character",          { fg = c.green })
  hi("@character.special",  { fg = c.amber })
  hi("@boolean",            { fg = c.amber })
  hi("@number",             { fg = c.amber })
  hi("@number.float",       { fg = c.amber })
  hi("@type",               { fg = c.teal })
  hi("@type.builtin",       { fg = c.teal })
  hi("@type.definition",    { fg = c.teal })
  hi("@type.qualifier",     { fg = c.accent })
  hi("@attribute",          { fg = c.accent })
  hi("@attribute.builtin",  { fg = c.accent })
  hi("@property",           { fg = c.blue })
  hi("@function",           with_style({ fg = c.blue }, cfg.styles.functions))
  hi("@function.builtin",   { fg = c.blue })
  hi("@function.call",      with_style({ fg = c.blue }, cfg.styles.functions))
  hi("@function.macro",     { fg = c.accent })
  hi("@function.method",    with_style({ fg = c.blue }, cfg.styles.functions))
  hi("@function.method.call", with_style({ fg = c.blue }, cfg.styles.functions))
  hi("@constructor",        { fg = c.blue })
  hi("@operator",           { fg = c.teal })
  hi("@keyword",            with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.coroutine",  with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.function",   with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.operator",   { fg = c.teal })
  hi("@keyword.import",     with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.type",       with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.modifier",   with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.repeat",     with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.return",     with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.exception",  with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@keyword.conditional", with_style({ fg = c.accent }, cfg.styles.keywords))
  hi("@punctuation.delimiter", { fg = c.fg_soft })
  hi("@punctuation.bracket",   { fg = c.fg_soft })
  hi("@punctuation.special",   { fg = c.teal })
  hi("@comment",            with_style({ fg = c.muted }, cfg.styles.comments))
  hi("@comment.documentation", { fg = c.subtle })
  hi("@comment.error",      { fg = c.bg, bg = c.red, bold = true })
  hi("@comment.warning",    { fg = c.bg, bg = c.amber, bold = true })
  hi("@comment.todo",       { fg = c.bg, bg = c.amber, bold = true })
  hi("@comment.note",       { fg = c.bg, bg = c.blue, bold = true })
  hi("@markup.strong",      { bold = true })
  hi("@markup.italic",      { italic = true })
  hi("@markup.strikethrough", { strikethrough = true })
  hi("@markup.underline",   { underline = true })
  hi("@markup.heading",     { fg = c.accent, bold = true })
  hi("@markup.quote",       { fg = c.subtle, italic = true })
  hi("@markup.math",        { fg = c.amber })
  hi("@markup.link",        { fg = c.blue, underline = true })
  hi("@markup.link.label",  { fg = c.teal })
  hi("@markup.link.url",    { fg = c.blue, underline = true })
  hi("@markup.raw",         { fg = c.green })
  hi("@markup.list",        { fg = c.accent })
  hi("@tag",                { fg = c.accent })
  hi("@tag.attribute",      { fg = c.amber })
  hi("@tag.delimiter",      { fg = c.fg_soft })
  hi("@diff.plus",          { fg = c.green })
  hi("@diff.minus",         { fg = c.red })
  hi("@diff.delta",         { fg = c.amber })

  -- LSP semantic tokens (link where helpful)
  hi("@lsp.type.class",         { link = "@type" })
  hi("@lsp.type.decorator",     { link = "@attribute" })
  hi("@lsp.type.enum",          { link = "@type" })
  hi("@lsp.type.enumMember",    { link = "@constant" })
  hi("@lsp.type.function",      { link = "@function" })
  hi("@lsp.type.interface",     { link = "@type" })
  hi("@lsp.type.macro",         { link = "@function.macro" })
  hi("@lsp.type.method",        { link = "@function.method" })
  hi("@lsp.type.namespace",     { link = "@module" })
  hi("@lsp.type.parameter",     { link = "@variable.parameter" })
  hi("@lsp.type.property",      { link = "@property" })
  hi("@lsp.type.struct",        { link = "@type" })
  hi("@lsp.type.type",          { link = "@type" })
  hi("@lsp.type.typeParameter", { link = "@type" })
  hi("@lsp.type.variable",      { link = "@variable" })

  -- Git signs / vcs
  hi("GitSignsAdd",    { fg = c.green })
  hi("GitSignsChange", { fg = c.amber })
  hi("GitSignsDelete", { fg = c.red })

  -- Telescope (common, harmless if unused)
  hi("TelescopeBorder",        { fg = c.border, bg = c.bg_alt })
  hi("TelescopeNormal",        { fg = c.fg, bg = c.bg_alt })
  hi("TelescopePromptBorder",  { fg = c.accent, bg = c.bg_alt })
  hi("TelescopePromptTitle",   { fg = c.bg, bg = c.accent, bold = true })
  hi("TelescopeSelection",     { bg = c.bg_sel, bold = true })
  hi("TelescopeMatching",      { fg = c.amber, bold = true })

  -- blink.cmp / nvim-cmp kind highlights
  hi("BlinkCmpMenu",           { fg = c.fg, bg = c.bg_alt })
  hi("BlinkCmpMenuBorder",     { fg = c.border, bg = c.bg_alt })
  hi("BlinkCmpMenuSelection",  { bg = c.bg_sel })
  hi("BlinkCmpLabelMatch",     { fg = c.amber, bold = true })
  hi("BlinkCmpDoc",            { fg = c.fg, bg = c.bg_alt })
  hi("BlinkCmpDocBorder",      { fg = c.border, bg = c.bg_alt })
  hi("CmpItemAbbrMatch",       { fg = c.amber, bold = true })
  hi("CmpItemAbbrMatchFuzzy",  { fg = c.amber })
  hi("CmpItemMenu",            { fg = c.muted })
  hi("CmpItemKindFunction",    { fg = c.blue })
  hi("CmpItemKindMethod",      { fg = c.blue })
  hi("CmpItemKindVariable",    { fg = c.fg })
  hi("CmpItemKindKeyword",     { fg = c.accent })
  hi("CmpItemKindText",        { fg = c.fg_soft })
  hi("CmpItemKindProperty",    { fg = c.blue })
  hi("CmpItemKindUnit",        { fg = c.amber })
  hi("CmpItemKindClass",       { fg = c.teal })
  hi("CmpItemKindInterface",   { fg = c.teal })
  hi("CmpItemKindModule",      { fg = c.teal })
  hi("CmpItemKindSnippet",     { fg = c.green })

  -- Trouble / quickfix / noice / misc plugins
  hi("TroubleNormal", { fg = c.fg, bg = c.bg_alt })
  hi("NoiceCmdlinePopupBorder", { fg = c.accent })
  hi("NoiceCmdlineIcon",        { fg = c.accent })
  hi("IblIndent",     { fg = "#2a2638" })
  hi("IblScope",      { fg = c.border })
  hi("MiniIconsAzure",  { fg = c.blue })
  hi("MiniIconsBlue",   { fg = c.blue })
  hi("MiniIconsCyan",   { fg = c.teal })
  hi("MiniIconsGreen",  { fg = c.green })
  hi("MiniIconsGrey",   { fg = c.fg_soft })
  hi("MiniIconsOrange", { fg = c.amber })
  hi("MiniIconsPurple", { fg = c.accent })
  hi("MiniIconsRed",    { fg = c.red })
  hi("MiniIconsYellow", { fg = c.amber })
end

return M
