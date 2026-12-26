vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "matugen"

local c = {
  bg        = "{{colors.surface.default.hex}}",
  bg_alt    = "{{colors.surface_container.default.hex}}",
  fg        = "{{colors.on_surface.default.hex}}",
  muted     = "{{colors.outline.default.hex}}",
  primary   = "{{colors.primary.default.hex}}",
  secondary = "{{colors.secondary.default.hex}}",
  tertiary  = "{{colors.tertiary.default.hex}}",
  sel_bg    = "{{colors.primary_container.default.hex}}",
  sel_fg    = "{{colors.on_primary_container.default.hex}}",
  err       = "{{colors.error.default.hex}}",
}

local set = vim.api.nvim_set_hl
set(0, "Normal",       { fg = c.fg, bg = c.bg })
set(0, "NormalFloat",  { fg = c.fg, bg = c.bg_alt })
set(0, "CursorLine",   { bg = c.bg_alt })
set(0, "LineNr",       { fg = c.muted })
set(0, "CursorLineNr", { fg = c.primary, bold = true })
set(0, "Visual",       { fg = c.sel_fg, bg = c.sel_bg })
set(0, "Search",       { fg = c.sel_fg, bg = c.sel_bg, bold = true })
set(0, "StatusLine",   { fg = c.fg, bg = c.bg_alt })
set(0, "Comment",      { fg = c.muted, italic = true })
set(0, "String",       { fg = c.tertiary })
set(0, "Function",     { fg = c.primary, bold = true })
set(0, "Keyword",      { fg = c.secondary, bold = true })
set(0, "Identifier",   { fg = c.fg })
set(0, "Type",         { fg = c.primary })
set(0, "DiagnosticError", { fg = c.err })
set(0, "DiagnosticWarn",  { fg = c.tertiary })
set(0, "DiagnosticInfo",  { fg = c.primary })
