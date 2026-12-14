vim.cmd("hi clear")
vim.g.colors_name = "forest"

local c = {
  bg      = "#132218",
  bg_alt  = "#1b2e22",
  border  = "#3a5243",
  fg      = "#d8e2dc",
  fg_dim  = "#b7c9be",
  fg_hi   = "#edf5f0",
  red     = "#e06c75",
  red_hi  = "#eb838b",
  green   = "#52b788",
  mint    = "#74c69d",
  yellow  = "#e5c07b",
  blue    = "#61afef",
  magenta = "#c678dd",
  cyan    = "#56b6c2",
}

local hl = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Core UI
hl("Normal",       { fg = c.fg, bg = "NONE" })
hl("NormalNC",     { fg = c.fg, bg = "NONE" })
hl("NormalFloat",  { fg = c.fg, bg = c.bg_alt })
hl("FloatBorder",  { fg = c.mint, bg = c.bg_alt })
hl("CursorLine",   { bg = c.bg_alt })
hl("CursorLineNr", { fg = c.mint, bold = true })
hl("LineNr",       { fg = c.border })
hl("SignColumn",   { bg = "NONE" })
hl("EndOfBuffer",  { fg = c.border, bg = "NONE" })
hl("Visual",       { bg = c.border })
hl("Search",       { fg = c.bg, bg = c.yellow })
hl("IncSearch",    { fg = c.bg, bg = c.mint })
hl("WinSeparator", { fg = c.border })
hl("Pmenu",        { fg = c.fg, bg = c.bg_alt })
hl("PmenuSel",     { fg = c.fg_hi, bg = c.border, bold = true })
hl("StatusLine",   { fg = c.fg, bg = c.bg_alt })
hl("StatusLineNC", { fg = c.border, bg = c.bg })

-- Syntax & Treesitter
hl("Comment",              { fg = c.border, italic = true })
hl("String",               { fg = c.green })
hl("Character",            { fg = c.green })
hl("Number",               { fg = c.yellow })
hl("Boolean",              { fg = c.yellow })
hl("Constant",             { fg = c.yellow })
hl("Identifier",           { fg = c.fg })
hl("Function",             { fg = c.blue })
hl("Keyword",              { fg = c.magenta })
hl("Statement",            { fg = c.magenta })
hl("Conditional",          { fg = c.magenta })
hl("Repeat",               { fg = c.magenta })
hl("Operator",             { fg = c.cyan })
hl("Type",                 { fg = c.yellow })
hl("PreProc",              { fg = c.cyan })
hl("Special",              { fg = c.mint })
hl("@variable",            { fg = c.fg })
hl("@variable.builtin",    { fg = c.red })
hl("@function.builtin",    { fg = c.cyan })
hl("@property",            { fg = c.fg_dim })
hl("@punctuation.bracket", { fg = c.fg_dim })

-- Diagnostics
hl("DiagnosticError", { fg = c.red_hi })
hl("DiagnosticWarn",  { fg = c.yellow })
hl("DiagnosticInfo",  { fg = c.blue })
hl("DiagnosticHint",  { fg = c.mint })
