-- hex, a Neovim colourscheme.
--
-- The Vim twin of the hex palette the other ports in this repo carry. Colours
-- come from tokens.css at the root of this repo, and the syntax roles repeat
-- the role to colour decisions in ports/zed/hex.json, so the same file reads
-- the same way in every editor.
--
-- The palette is seeded from the mallard: head green (accent), wing slate
-- (surfaces), neck lavender (text), speculum periwinkle (link), chest oxblood
-- (danger), bill amber (warn). Teal, plum and orange are muted derivations the
-- design system does not publish.
--
-- gui colours only; requires 'termguicolors'. Install the file at
-- ~/.config/nvim/colors/hex.lua and pick it with :colorscheme hex.

vim.o.background = "dark"

if vim.g.colors_name then
  vim.cmd("highlight clear")
end
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "hex"

local p = {
  bg = "#17161d", -- --bg
  bg_dark = "#121118", -- --nav-bg
  surface = "#201f29", -- --surface
  surface_2 = "#272633", -- --surface-2
  surface_3 = "#2c2b34", -- border.variant
  overlay = "#1c1b23", -- between --bg and --surface
  hover = "#24232e", -- --row-hover
  active = "#2f2e3a", -- hover, one step up
  border = "#3e3e48", -- border, one step up
  text = "#e9eaf1", -- --text
  text_dim = "#d7d9e3", -- --nav-text
  muted = "#9a9db2", -- --muted
  subtle = "#80849a", -- --nav-muted
  faint = "#5c6076", -- between --border and --nav-muted
  accent = "#6aa88d", -- --accent-strong
  accent_dim = "#3d6756", -- --accent
  on_accent = "#eef4f0", -- --on-accent
  link = "#9fb0cf", -- --link
  hint = "#7facab", -- derived teal; the hint role the Zed theme carries
  success = "#5fa887", -- --success
  warn = "#e0a94c", -- --warn
  danger = "#e0705a", -- --danger
  teal = "#7facab", -- derived from link and success; the hint colour
  plum = "#b39dcc", -- derived
  orange = "#e08d53", -- derived from warn and danger
  lavender = "#acafc4", -- neck lavender seed
  type = "#b5c0d7", -- link, one step toward --text
  sel = "#3f4556", -- link at 40% over --bg
  cursorline = "#201f29",
  error_bg = "#3b2a30",
  warn_bg = "#3f3326",
  info_bg = "#2a3540",
  hint_bg = "#2a3540",
  ok_bg = "#293236",
  diff_add = "#293236",
  diff_change = "#3f3326",
  diff_delete = "#3b2a30",
  diff_add_text = "#2e3d38",
  diff_delete_text = "#402e34",
}

local function hl(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

local function link(groups, target)
  for _, group in ipairs(groups) do
    hl(group, { link = target })
  end
end

hl("Normal", { fg = p.text, bg = p.bg })
hl("NormalNC", { fg = p.text, bg = p.bg })
hl("NormalFloat", { fg = p.text, bg = p.surface })
hl("FloatBorder", { fg = p.border, bg = p.surface })
hl("FloatTitle", { fg = p.text_dim, bg = p.surface, bold = true })
hl("FloatFooter", { fg = p.muted, bg = p.surface })

hl("Cursor", { fg = p.bg, bg = p.accent })
link({ "lCursor", "CursorIM", "TermCursor" }, "Cursor")
hl("CursorLine", { bg = p.cursorline })
hl("CursorColumn", { bg = p.cursorline })
hl("ColorColumn", { bg = p.bg_dark })
hl("CursorLineNr", { fg = p.accent, bold = true })
hl("LineNr", { fg = p.faint })
hl("LineNrAbove", { fg = p.faint })
hl("LineNrBelow", { fg = p.faint })
hl("SignColumn", { fg = p.muted, bg = p.bg })
hl("Folded", { fg = p.link, bg = p.surface_2 })
hl("FoldColumn", { fg = p.faint, bg = p.bg })

hl("StatusLine", { fg = p.text_dim, bg = p.surface })
hl("StatusLineNC", { fg = p.subtle, bg = p.bg_dark })
hl("WinBar", { fg = p.text_dim, bg = p.bg })
hl("WinBarNC", { fg = p.subtle, bg = p.bg })
hl("WinSeparator", { fg = p.surface_3 })
link({ "VertSplit" }, "WinSeparator")
hl("TabLine", { fg = p.subtle, bg = p.bg_dark })
hl("TabLineFill", { bg = p.bg_dark })
hl("TabLineSel", { fg = p.text, bg = p.surface, bold = true })

hl("Pmenu", { fg = p.text_dim, bg = p.surface })
hl("PmenuSel", { fg = p.bg, bg = p.accent, bold = true })
hl("PmenuKind", { fg = p.accent, bg = p.surface })
hl("PmenuKindSel", { fg = p.bg, bg = p.accent })
hl("PmenuExtra", { fg = p.subtle, bg = p.surface })
hl("PmenuExtraSel", { fg = p.bg, bg = p.accent })
hl("PmenuSbar", { bg = p.surface_2 })
hl("PmenuThumb", { bg = p.border })
hl("PmenuBorder", { fg = p.border, bg = p.surface })
hl("PmenuMatch", { fg = p.accent, bold = true })
hl("PmenuMatchSel", { fg = p.bg, bg = p.accent, bold = true })
link({ "WildMenu" }, "PmenuSel")

hl("Visual", { bg = p.sel })
link({ "VisualNOS" }, "Visual")
hl("Search", { fg = p.bg, bg = p.warn })
hl("IncSearch", { fg = p.bg, bg = p.accent, bold = true })
link({ "CurSearch" }, "IncSearch")
hl("Substitute", { fg = p.bg, bg = p.orange })
hl("MatchParen", { fg = p.accent, bg = "#283333", bold = true })

hl("NonText", { fg = p.surface_3 })
link({ "SpecialKey", "Whitespace" }, "NonText")
hl("EndOfBuffer", { fg = p.bg })
hl("Conceal", { fg = p.subtle })
hl("Directory", { fg = p.link })
hl("Title", { fg = p.text_dim, bold = true })
hl("ErrorMsg", { fg = p.danger, bold = true })
hl("WarningMsg", { fg = p.warn })
hl("MoreMsg", { fg = p.accent })
hl("ModeMsg", { fg = p.text_dim, bold = true })
hl("Question", { fg = p.accent })
hl("QuickFixLine", { bg = p.surface_2 })
hl("Debug", { fg = p.orange })
hl("Ignore", {})

hl("SpellBad", { sp = p.danger, undercurl = true })
hl("SpellCap", { sp = p.warn, undercurl = true })
hl("SpellLocal", { sp = p.hint, undercurl = true })
hl("SpellRare", { sp = p.plum, undercurl = true })

hl("Added", { fg = p.success })
hl("Changed", { fg = p.warn })
hl("Removed", { fg = p.danger })
hl("DiffAdd", { bg = p.diff_add })
hl("DiffChange", { bg = p.diff_change })
hl("DiffDelete", { bg = p.diff_delete })
hl("DiffText", { bg = p.diff_add_text })
link({ "diffAdded" }, "Added")
link({ "diffRemoved" }, "Removed")
link({ "diffChanged" }, "Changed")
hl("diffOldFile", { fg = p.warn })
hl("diffNewFile", { fg = p.link })

hl("Comment", { fg = p.subtle, italic = true })
hl("Constant", { fg = p.warn })
hl("String", { fg = p.success })
hl("Character", { fg = p.success })
hl("Number", { fg = p.warn })
hl("Boolean", { fg = p.warn })
hl("Float", { fg = p.warn })
hl("Identifier", { fg = p.text })
hl("Function", { fg = p.link })
hl("Statement", { fg = p.accent })
hl("Conditional", { fg = p.accent })
hl("Repeat", { fg = p.accent })
hl("Label", { fg = p.link })
hl("Operator", { fg = p.lavender })
hl("Keyword", { fg = p.accent })
hl("Exception", { fg = p.accent })
hl("PreProc", { fg = p.plum })
hl("Include", { fg = p.plum })
hl("Define", { fg = p.plum })
hl("Macro", { fg = p.plum })
hl("PreCondit", { fg = p.plum })
hl("Type", { fg = p.type })
hl("StorageClass", { fg = p.accent })
hl("Structure", { fg = p.type })
hl("Typedef", { fg = p.type })
hl("Special", { fg = p.plum })
hl("SpecialChar", { fg = p.orange })
hl("Tag", { fg = p.link })
hl("Delimiter", { fg = p.lavender })
hl("SpecialComment", { fg = p.subtle, italic = true })
hl("Underlined", { fg = p.link, underline = true })
hl("Bold", { bold = true })
hl("Italic", { italic = true })
hl("Todo", { fg = p.bg, bg = p.warn, bold = true })
hl("Error", { fg = p.danger })

local ts = {
  ["@variable"] = { fg = p.text },
  ["@variable.builtin"] = { fg = p.warn },
  ["@variable.parameter"] = { fg = p.text },
  ["@variable.parameter.builtin"] = { fg = p.warn },
  ["@variable.member"] = { fg = p.text_dim },
  ["@constant"] = { fg = p.warn },
  ["@constant.builtin"] = { fg = p.warn },
  ["@constant.macro"] = { fg = p.plum },
  ["@module"] = { fg = p.text_dim },
  ["@module.builtin"] = { fg = p.warn },
  ["@label"] = { fg = p.link },
  ["@string"] = { fg = p.success },
  ["@string.documentation"] = { fg = p.success, italic = true },
  ["@string.regexp"] = { fg = p.teal },
  ["@string.escape"] = { fg = p.orange },
  ["@string.special"] = { fg = p.teal },
  ["@string.special.symbol"] = { fg = p.teal },
  ["@string.special.url"] = { fg = p.teal, underline = true },
  ["@character"] = { fg = p.success },
  ["@character.special"] = { fg = p.orange },
  ["@boolean"] = { fg = p.warn },
  ["@number"] = { fg = p.warn },
  ["@number.float"] = { fg = p.warn },
  ["@type"] = { fg = p.type },
  ["@type.builtin"] = { fg = p.type },
  ["@type.definition"] = { fg = p.type },
  ["@attribute"] = { fg = p.link },
  ["@attribute.builtin"] = { fg = p.warn },
  ["@property"] = { fg = p.text_dim },
  ["@function"] = { fg = p.link },
  ["@function.builtin"] = { fg = p.link },
  ["@function.call"] = { fg = p.link },
  ["@function.macro"] = { fg = p.plum },
  ["@function.method"] = { fg = p.link },
  ["@function.method.call"] = { fg = p.link },
  ["@constructor"] = { fg = p.link },
  ["@operator"] = { fg = p.lavender },
  ["@keyword"] = { fg = p.accent },
  ["@keyword.coroutine"] = { fg = p.accent },
  ["@keyword.function"] = { fg = p.accent },
  ["@keyword.operator"] = { fg = p.accent },
  ["@keyword.import"] = { fg = p.plum },
  ["@keyword.type"] = { fg = p.accent },
  ["@keyword.modifier"] = { fg = p.accent },
  ["@keyword.repeat"] = { fg = p.accent },
  ["@keyword.return"] = { fg = p.accent },
  ["@keyword.debug"] = { fg = p.orange },
  ["@keyword.exception"] = { fg = p.accent },
  ["@keyword.conditional"] = { fg = p.accent },
  ["@keyword.conditional.ternary"] = { fg = p.lavender },
  ["@keyword.directive"] = { fg = p.plum },
  ["@keyword.directive.define"] = { fg = p.plum },
  ["@punctuation.delimiter"] = { fg = p.lavender },
  ["@punctuation.bracket"] = { fg = p.lavender },
  ["@punctuation.special"] = { fg = p.orange },
  ["@comment"] = { fg = p.subtle, italic = true },
  ["@comment.documentation"] = { fg = p.subtle, italic = true },
  ["@comment.error"] = { fg = p.bg, bg = p.danger, bold = true },
  ["@comment.warning"] = { fg = p.bg, bg = p.warn, bold = true },
  ["@comment.todo"] = { fg = p.bg, bg = p.warn, bold = true },
  ["@comment.note"] = { fg = p.bg, bg = p.hint, bold = true },
  ["@markup.strong"] = { fg = p.warn, bold = true },
  ["@markup.italic"] = { fg = p.link, italic = true },
  ["@markup.strikethrough"] = { fg = p.subtle, strikethrough = true },
  ["@markup.underline"] = { fg = p.link, underline = true },
  ["@markup.heading"] = { fg = p.text_dim, bold = true },
  ["@markup.heading.1"] = { fg = p.text_dim, bold = true },
  ["@markup.heading.2"] = { fg = p.text_dim, bold = true },
  ["@markup.heading.3"] = { fg = p.text_dim, bold = true },
  ["@markup.heading.4"] = { fg = p.text_dim, bold = true },
  ["@markup.heading.5"] = { fg = p.text_dim, bold = true },
  ["@markup.heading.6"] = { fg = p.text_dim, bold = true },
  ["@markup.quote"] = { fg = p.subtle, italic = true },
  ["@markup.math"] = { fg = p.teal },
  ["@markup.link"] = { fg = p.link, underline = true },
  ["@markup.link.label"] = { fg = p.link },
  ["@markup.link.url"] = { fg = p.teal, underline = true },
  ["@markup.raw"] = { fg = p.success },
  ["@markup.raw.block"] = { fg = p.success },
  ["@markup.list"] = { fg = p.accent },
  ["@markup.list.checked"] = { fg = p.success },
  ["@markup.list.unchecked"] = { fg = p.subtle },
  ["@diff.plus"] = { fg = p.success },
  ["@diff.minus"] = { fg = p.danger },
  ["@diff.delta"] = { fg = p.warn },
  ["@tag"] = { fg = p.link },
  ["@tag.builtin"] = { fg = p.warn },
  ["@tag.attribute"] = { fg = p.link },
  ["@tag.delimiter"] = { fg = p.lavender },
}

for group, spec in pairs(ts) do
  hl(group, spec)
end

local lsp = {
  ["@lsp.type.class"] = { fg = p.type },
  ["@lsp.type.decorator"] = { fg = p.link },
  ["@lsp.type.enum"] = { fg = p.type },
  ["@lsp.type.enumMember"] = { fg = p.warn },
  ["@lsp.type.function"] = { fg = p.link },
  ["@lsp.type.interface"] = { fg = p.type },
  ["@lsp.type.macro"] = { fg = p.plum },
  ["@lsp.type.method"] = { fg = p.link },
  ["@lsp.type.namespace"] = { fg = p.text_dim },
  ["@lsp.type.parameter"] = { fg = p.text },
  ["@lsp.type.property"] = { fg = p.text_dim },
  ["@lsp.type.struct"] = { fg = p.type },
  ["@lsp.type.type"] = { fg = p.type },
  ["@lsp.type.typeParameter"] = { fg = p.type },
  ["@lsp.type.variable"] = { fg = p.text },
  ["@lsp.mod.deprecated"] = { fg = p.subtle, strikethrough = true },
  ["@lsp.mod.readonly"] = { fg = p.warn },
  ["@lsp.typemod.variable.defaultLibrary"] = { fg = p.warn },
  ["@lsp.typemod.function.defaultLibrary"] = { fg = p.link },
  ["@lsp.typemod.method.defaultLibrary"] = { fg = p.link },
}

for group, spec in pairs(lsp) do
  hl(group, spec)
end

hl("DiagnosticError", { fg = p.danger })
hl("DiagnosticWarn", { fg = p.warn })
hl("DiagnosticInfo", { fg = p.link })
hl("DiagnosticHint", { fg = p.hint })
hl("DiagnosticOk", { fg = p.success })
hl("DiagnosticVirtualTextError", { fg = p.danger, bg = p.error_bg })
hl("DiagnosticVirtualTextWarn", { fg = p.warn, bg = p.warn_bg })
hl("DiagnosticVirtualTextInfo", { fg = p.link, bg = p.info_bg })
hl("DiagnosticVirtualTextHint", { fg = p.hint, bg = p.hint_bg })
hl("DiagnosticVirtualTextOk", { fg = p.success, bg = p.ok_bg })
hl("DiagnosticUnderlineError", { sp = p.danger, undercurl = true })
hl("DiagnosticUnderlineWarn", { sp = p.warn, undercurl = true })
hl("DiagnosticUnderlineInfo", { sp = p.link, undercurl = true })
hl("DiagnosticUnderlineHint", { sp = p.hint, undercurl = true })
hl("DiagnosticUnderlineOk", { sp = p.success, undercurl = true })
hl("DiagnosticFloatingError", { fg = p.danger, bg = p.surface })
hl("DiagnosticFloatingWarn", { fg = p.warn, bg = p.surface })
hl("DiagnosticFloatingInfo", { fg = p.link, bg = p.surface })
hl("DiagnosticFloatingHint", { fg = p.hint, bg = p.surface })
hl("DiagnosticFloatingOk", { fg = p.success, bg = p.surface })
hl("DiagnosticSignError", { fg = p.danger, bg = p.bg })
hl("DiagnosticSignWarn", { fg = p.warn, bg = p.bg })
hl("DiagnosticSignInfo", { fg = p.link, bg = p.bg })
hl("DiagnosticSignHint", { fg = p.hint, bg = p.bg })
hl("DiagnosticSignOk", { fg = p.success, bg = p.bg })
hl("DiagnosticDeprecated", { sp = p.danger, strikethrough = true })
hl("DiagnosticUnnecessary", { fg = p.faint })

hl("LspReferenceText", { bg = "#25252f" })
hl("LspReferenceRead", { bg = "#25252f" })
hl("LspReferenceWrite", { bg = "#35353e" })
hl("LspSignatureActiveParameter", { fg = p.warn, bg = p.hover })
hl("LspCodeLens", { fg = p.subtle })
hl("LspCodeLensSeparator", { fg = p.faint })
hl("LspInlayHint", { fg = p.faint, bg = p.bg_dark })

hl("GitSignsAdd", { fg = p.success })
hl("GitSignsChange", { fg = p.warn })
hl("GitSignsDelete", { fg = p.danger })
hl("GitSignsAddNr", { fg = p.success })
hl("GitSignsChangeNr", { fg = p.warn })
hl("GitSignsDeleteNr", { fg = p.danger })
link({ "GitSignsAddLn" }, "DiffAdd")
link({ "GitSignsChangeLn" }, "DiffChange")
link({ "GitSignsDeleteLn" }, "DiffDelete")
link({ "GitSignsAddInline" }, "DiffAdd")
link({ "GitSignsDeleteInline" }, "DiffDelete")
link({ "GitSignsChangeInline" }, "DiffChange")

hl("BufferLineFill", { bg = p.bg_dark })
hl("BufferLineBackground", { fg = p.subtle, bg = p.bg_dark })
hl("BufferLineBuffer", { fg = p.subtle, bg = p.bg_dark })
hl("BufferLineBufferSelected", { fg = p.text, bg = p.surface, bold = true, italic = false })
hl("BufferLineBufferVisible", { fg = p.muted, bg = p.bg_dark })
hl("BufferLineCloseButton", { fg = p.subtle, bg = p.bg_dark })
hl("BufferLineCloseButtonSelected", { fg = p.danger, bg = p.surface })
hl("BufferLineCloseButtonVisible", { fg = p.subtle, bg = p.bg_dark })
hl("BufferLineIndicatorSelected", { fg = p.accent, bg = p.surface })
hl("BufferLineIndicatorVisible", { fg = p.surface_3, bg = p.bg_dark })
hl("BufferLineModified", { fg = p.warn, bg = p.bg_dark })
hl("BufferLineModifiedSelected", { fg = p.warn, bg = p.surface })
hl("BufferLineModifiedVisible", { fg = p.warn, bg = p.bg_dark })
hl("BufferLineSeparator", { fg = p.surface_3, bg = p.bg_dark })
hl("BufferLineSeparatorSelected", { fg = p.surface_3, bg = p.surface })
hl("BufferLineSeparatorVisible", { fg = p.surface_3, bg = p.bg_dark })
hl("BufferLineTab", { fg = p.subtle, bg = p.bg_dark })
hl("BufferLineTabSelected", { fg = p.on_accent, bg = p.accent })
hl("BufferLineTabClose", { fg = p.danger, bg = p.bg_dark })
hl("BufferLineDuplicate", { fg = p.faint, bg = p.bg_dark, italic = true })
hl("BufferLineDuplicateSelected", { fg = p.faint, bg = p.surface, italic = true })
hl("BufferLineNumbers", { fg = p.subtle, bg = p.bg_dark })
hl("BufferLineNumbersSelected", { fg = p.text, bg = p.surface })
hl("BufferLineError", { fg = p.danger, bg = p.bg_dark })
hl("BufferLineErrorSelected", { fg = p.danger, bg = p.surface })
hl("BufferLineWarning", { fg = p.warn, bg = p.bg_dark })
hl("BufferLineWarningSelected", { fg = p.warn, bg = p.surface })
hl("BufferLineInfo", { fg = p.link, bg = p.bg_dark })
hl("BufferLineInfoSelected", { fg = p.link, bg = p.surface })
hl("BufferLineHint", { fg = p.hint, bg = p.bg_dark })
hl("BufferLineHintSelected", { fg = p.hint, bg = p.surface })
hl("BufferLinePick", { fg = p.warn, bg = p.bg_dark, bold = true })
hl("BufferLinePickSelected", { fg = p.warn, bg = p.surface, bold = true })
hl("BufferLineGroupLabel", { fg = p.on_accent, bg = p.accent })
hl("BufferLineTruncMarker", { fg = p.surface_3, bg = p.bg_dark })
hl("BufferLineOffsetSeparator", { fg = p.surface_3, bg = p.bg_dark })

local telescope = {
  TelescopeNormal = { fg = p.text, bg = p.surface },
  TelescopeBorder = { fg = p.border, bg = p.surface },
  TelescopeTitle = { fg = p.text_dim, bg = p.surface, bold = true },
  TelescopePromptNormal = { fg = p.text, bg = p.surface_2 },
  TelescopePromptBorder = { fg = p.accent_dim, bg = p.surface_2 },
  TelescopePromptTitle = { fg = p.bg, bg = p.accent, bold = true },
  TelescopePromptPrefix = { fg = p.accent, bg = p.surface_2 },
  TelescopePromptCounter = { fg = p.faint, bg = p.surface_2 },
  TelescopeResultsNormal = { fg = p.text_dim, bg = p.surface },
  TelescopeResultsBorder = { fg = p.border, bg = p.surface },
  TelescopeResultsTitle = { fg = p.text_dim, bg = p.surface, bold = true },
  TelescopePreviewNormal = { fg = p.text_dim, bg = p.bg },
  TelescopePreviewBorder = { fg = p.border, bg = p.bg },
  TelescopePreviewTitle = { fg = p.text_dim, bg = p.bg, bold = true },
  TelescopeSelection = { fg = p.text, bg = p.hover },
  TelescopeSelectionCaret = { fg = p.accent, bg = p.hover },
  TelescopeMultiSelection = { fg = p.warn, bg = p.hover },
  TelescopeMatching = { fg = p.accent, bold = true },
}

for group, spec in pairs(telescope) do
  hl(group, spec)
end

hl("WhichKey", { fg = p.danger })
hl("WhichKeyGroup", { fg = p.link })
hl("WhichKeyDesc", { fg = p.text_dim })
hl("WhichKeySeparator", { fg = p.faint })
hl("WhichKeyFloat", { bg = p.surface })
hl("WhichKeyBorder", { fg = p.border, bg = p.surface })
hl("WhichKeyValue", { fg = p.subtle })
hl("WhichKeyNormal", { bg = p.surface })
hl("WhichKeyTitle", { fg = p.text_dim, bg = p.surface, bold = true })

hl("NoiceCmdline", { fg = p.text, bg = p.surface })
hl("NoiceCmdlineIcon", { fg = p.accent })
hl("NoiceCmdlineIconSearch", { fg = p.warn })
hl("NoiceCmdlinePopup", { fg = p.text, bg = p.surface })
hl("NoiceCmdlinePopupBorder", { fg = p.accent_dim, bg = p.surface })
hl("NoiceCmdlinePopupTitle", { fg = p.text_dim, bg = p.surface })
hl("NoiceConfirm", { fg = p.text, bg = p.surface })
hl("NoiceConfirmBorder", { fg = p.accent_dim, bg = p.surface })
hl("NoiceMini", { fg = p.text_dim, bg = p.surface })
hl("NoicePopup", { fg = p.text, bg = p.surface })
hl("NoicePopupBorder", { fg = p.border, bg = p.surface })
hl("NoicePopupmenu", { fg = p.text_dim, bg = p.surface })
hl("NoicePopupmenuBorder", { fg = p.border, bg = p.surface })
hl("NoicePopupmenuMatch", { fg = p.accent, bold = true })
hl("NoicePopupmenuSelected", { fg = p.bg, bg = p.accent })
hl("NoiceScrollbar", { bg = p.surface })
hl("NoiceScrollbarThumb", { bg = p.border })
hl("NoiceVirtualText", { fg = p.accent })
hl("NoiceLspProgressTitle", { fg = p.text_dim })
hl("NoiceLspProgressClient", { fg = p.link })
hl("NoiceLspProgressSpinner", { fg = p.accent })
hl("NoiceFormatProgressDone", { fg = p.bg, bg = p.accent })
hl("NoiceFormatProgressTodo", { fg = p.subtle, bg = p.surface_2 })

hl("TroubleNormal", { fg = p.text_dim, bg = p.bg })
hl("TroubleNormalNC", { fg = p.text_dim, bg = p.bg })
hl("TroubleText", { fg = p.text_dim })
hl("TroubleCount", { fg = p.bg, bg = p.accent, bold = true })
hl("TroubleFile", { fg = p.text })
hl("TroubleDirectory", { fg = p.link })
hl("TroubleIndent", { fg = p.surface_3 })
hl("TroubleIndentScope", { fg = p.faint })
hl("TroublePos", { fg = p.faint })
hl("TroubleSource", { fg = p.subtle })
hl("TroubleCode", { fg = p.text_dim })
hl("TroubleFold", { fg = p.accent })
hl("TroubleBasename", { fg = p.muted })
hl("TroubleFolderName", { fg = p.link })
hl("TroubleFileName", { fg = p.text })
hl("TroublePreview", { fg = p.text, bg = p.hover })
hl("TroubleIconError", { link = "DiagnosticError" })
hl("TroubleIconWarn", { link = "DiagnosticWarn" })
hl("TroubleIconInfo", { link = "DiagnosticInfo" })
hl("TroubleIconHint", { link = "DiagnosticHint" })

hl("FlashBackdrop", { fg = p.faint })
hl("FlashLabel", { fg = p.bg, bg = p.danger, bold = true })
hl("FlashMatch", { fg = p.text, bg = p.hover })
hl("FlashCurrent", { fg = p.text, bg = p.hover })
hl("FlashPrompt", { fg = p.text_dim, bg = p.surface })
hl("FlashPromptIcon", { fg = p.accent, bg = p.surface })
hl("FlashCursor", { fg = p.bg, bg = p.accent })

hl("BlinkCmpMenu", { fg = p.text_dim, bg = p.surface })
hl("BlinkCmpMenuBorder", { fg = p.border, bg = p.surface })
hl("BlinkCmpMenuSelection", { fg = p.text, bg = p.hover, bold = true })
hl("BlinkCmpScrollBarThumb", { bg = p.border })
hl("BlinkCmpScrollBarGutter", { bg = p.surface_2 })
hl("BlinkCmpLabel", { fg = p.text_dim })
hl("BlinkCmpLabelDeprecated", { fg = p.subtle, strikethrough = true })
hl("BlinkCmpLabelMatch", { fg = p.accent, bold = true })
hl("BlinkCmpLabelDetail", { fg = p.subtle })
hl("BlinkCmpLabelDescription", { fg = p.subtle })
hl("BlinkCmpKind", { fg = p.link })
hl("BlinkCmpSource", { fg = p.faint })
hl("BlinkCmpGhostText", { fg = p.faint, italic = true })
hl("BlinkCmpDoc", { fg = p.text_dim, bg = p.surface })
hl("BlinkCmpDocBorder", { fg = p.border, bg = p.surface })
hl("BlinkCmpDocSeparator", { fg = p.surface_3, bg = p.surface })
hl("BlinkCmpSignatureHelp", { fg = p.text_dim, bg = p.surface })
hl("BlinkCmpSignatureHelpBorder", { fg = p.border, bg = p.surface })
hl("BlinkCmpSignatureHelpActiveParameter", { fg = p.warn, bold = true })

hl("SnacksNormal", { fg = p.text, bg = p.surface })
hl("SnacksNormalNC", { fg = p.text, bg = p.surface })
hl("SnacksWinBar", { fg = p.text_dim, bg = p.surface })
hl("SnacksWinBarNC", { fg = p.subtle, bg = p.surface })
hl("SnacksBackdrop", { bg = p.bg_dark })
hl("SnacksZenIcon", { fg = p.accent })
hl("SnacksInputNormal", { fg = p.text, bg = p.surface_2 })
hl("SnacksInputBorder", { fg = p.accent_dim, bg = p.surface_2 })
hl("SnacksInputTitle", { fg = p.bg, bg = p.accent, bold = true })
hl("SnacksInputIcon", { fg = p.accent, bg = p.surface_2 })
hl("SnacksInputPrompt", { fg = p.accent, bg = p.surface_2 })
hl("SnacksIndent", { fg = p.surface_3 })
hl("SnacksIndentScope", { fg = p.faint })
hl("SnacksIndentBlank", { fg = p.surface_3 })
hl("SnacksPicker", { fg = p.text_dim, bg = p.surface })
hl("SnacksPickerBorder", { fg = p.border, bg = p.surface })
hl("SnacksPickerTitle", { fg = p.bg, bg = p.accent, bold = true })
hl("SnacksPickerBoxBorder", { fg = p.border, bg = p.surface })
hl("SnacksPickerInputBorder", { fg = p.accent_dim, bg = p.surface_2 })
hl("SnacksPickerInputTitle", { fg = p.bg, bg = p.accent, bold = true })
hl("SnacksPickerListBorder", { fg = p.border, bg = p.surface })
hl("SnacksPickerListTitle", { fg = p.text_dim, bg = p.surface })
hl("SnacksPickerPreviewBorder", { fg = p.border, bg = p.bg })
hl("SnacksPickerPreviewTitle", { fg = p.text_dim, bg = p.bg })
hl("SnacksPickerPickerBorder", { fg = p.border, bg = p.surface })
hl("SnacksPickerPickerTitle", { fg = p.text_dim, bg = p.surface })
hl("SnacksPickerMatch", { fg = p.accent, bold = true })
hl("SnacksPickerFile", { fg = p.text_dim })
hl("SnacksPickerDir", { fg = p.subtle })
hl("SnacksPickerIcon", { fg = p.link })
hl("SnacksPickerDesc", { fg = p.subtle })
hl("SnacksPickerLabel", { fg = p.plum })
hl("SnacksPickerComment", { fg = p.subtle, italic = true })
hl("SnacksPickerTree", { fg = p.surface_3 })
hl("SnacksPickerCol", { fg = p.faint })
hl("SnacksPickerCursorLine", { bg = p.hover })
hl("SnacksPickerSearch", { fg = p.bg, bg = p.warn })
hl("SnacksPickerSelected", { fg = p.warn })
hl("SnacksPickerToggle", { fg = p.subtle })
hl("SnacksPickerPathHidden", { fg = p.subtle })
hl("SnacksPickerPathIgnored", { fg = p.faint })
hl("SnacksPickerGitBranch", { fg = p.plum })
hl("SnacksPickerGitStatusAdded", { fg = p.success })
hl("SnacksPickerGitStatusModified", { fg = p.warn })
hl("SnacksPickerGitStatusDeleted", { fg = p.danger })
hl("SnacksPickerGitStatusRenamed", { fg = p.link })
hl("SnacksPickerGitCommit", { fg = p.faint })
hl("SnacksNotifierInfo", { fg = p.link, bg = p.surface })
hl("SnacksNotifierWarn", { fg = p.warn, bg = p.surface })
hl("SnacksNotifierError", { fg = p.danger, bg = p.surface })
hl("SnacksNotifierDebug", { fg = p.subtle, bg = p.surface })
hl("SnacksNotifierTrace", { fg = p.plum, bg = p.surface })
hl("SnacksNotifierTitleInfo", { fg = p.link, bold = true })
hl("SnacksNotifierTitleWarn", { fg = p.warn, bold = true })
hl("SnacksNotifierTitleError", { fg = p.danger, bold = true })
hl("SnacksNotifierBorderInfo", { fg = p.link, bg = p.surface })
hl("SnacksNotifierBorderWarn", { fg = p.warn, bg = p.surface })
hl("SnacksNotifierBorderError", { fg = p.danger, bg = p.surface })
hl("SnacksNotifierFooterInfo", { fg = p.link })
hl("SnacksNotifierFooterWarn", { fg = p.warn })
hl("SnacksNotifierFooterError", { fg = p.danger })
hl("SnacksDashboardHeader", { fg = p.accent })
hl("SnacksDashboardIcon", { fg = p.link })
hl("SnacksDashboardKey", { fg = p.warn })
hl("SnacksDashboardDesc", { fg = p.text_dim })
hl("SnacksDashboardFile", { fg = p.link })
hl("SnacksDashboardDir", { fg = p.subtle })
hl("SnacksDashboardFooter", { fg = p.muted })
hl("SnacksDashboardTitle", { fg = p.text_dim, bold = true })
hl("SnacksDashboardTerminal", { fg = p.text_dim, bg = p.bg })
hl("SnacksImage", { bg = p.surface_2 })

hl("IblIndent", { fg = p.surface_3 })
hl("IblScope", { fg = p.faint })
hl("IblWhitespace", { fg = p.surface_3 })

hl("MiniIconsAzure", { fg = p.link })
hl("MiniIconsBlue", { fg = p.link })
hl("MiniIconsCyan", { fg = p.teal })
hl("MiniIconsGreen", { fg = p.success })
hl("MiniIconsGrey", { fg = p.lavender })
hl("MiniIconsOrange", { fg = p.orange })
hl("MiniIconsPurple", { fg = p.plum })
hl("MiniIconsRed", { fg = p.danger })
hl("MiniIconsYellow", { fg = p.warn })

hl("MasonNormal", { fg = p.text_dim, bg = p.surface })
hl("MasonHeader", { fg = p.bg, bg = p.accent, bold = true })
hl("MasonHeaderSecondary", { fg = p.bg, bg = p.link, bold = true })
hl("MasonHighlight", { fg = p.accent })
hl("MasonHighlightBlock", { fg = p.bg, bg = p.accent })
hl("MasonHighlightBlockBold", { fg = p.bg, bg = p.accent, bold = true })
hl("MasonMuted", { fg = p.subtle })
hl("MasonMutedBlock", { fg = p.subtle, bg = p.surface_2 })
hl("MasonError", { fg = p.danger })
hl("MasonWarning", { fg = p.warn })
hl("MasonHeading", { fg = p.text_dim, bold = true })
hl("MasonLink", { fg = p.link, underline = true })
hl("MasonCode", { fg = p.plum })

hl("LazyNormal", { fg = p.text_dim, bg = p.surface })
hl("LazyButton", { fg = p.text_dim, bg = p.surface_2 })
hl("LazyButtonActive", { fg = p.bg, bg = p.accent, bold = true })
hl("LazyH1", { fg = p.bg, bg = p.accent, bold = true })
hl("LazyH2", { fg = p.text_dim, bold = true })
hl("LazySpecial", { fg = p.plum })
hl("LazyDir", { fg = p.link })
hl("LazyUrl", { fg = p.teal })
hl("LazyCommit", { fg = p.warn })
hl("LazyCommitIssue", { fg = p.warn })
hl("LazyCommitType", { fg = p.orange })
hl("LazyValue", { fg = p.text })
hl("LazyProp", { fg = p.muted })
hl("LazyError", { fg = p.danger })
hl("LazyWarning", { fg = p.warn })
hl("LazyDimmed", { fg = p.faint })
hl("LazyOperator", { fg = p.lavender })
hl("LazyAccent", { fg = p.accent })
hl("LazyComment", { fg = p.subtle, italic = true })
hl("LazyProgressDone", { fg = p.accent, bold = true })
hl("LazyProgressTodo", { fg = p.surface_3, bold = true })
hl("LazyNoCond", { fg = p.faint })

hl("GrugFarHelpHeader", { fg = p.text_dim, bold = true })
hl("GrugFarHelpHeaderKey", { fg = p.accent })
hl("GrugFarInputLabel", { fg = p.link })
hl("GrugFarInputPlaceholder", { fg = p.faint })
hl("GrugFarInput", { fg = p.text })
hl("GrugFarResultsHeader", { fg = p.text_dim, bold = true })
hl("GrugFarResultsPath", { fg = p.link })
hl("GrugFarResultsMatch", { fg = p.warn })
hl("GrugFarResultsStats", { fg = p.subtle })
hl("GrugFarResultsLineNo", { fg = p.faint })
hl("GrugFarResultsLineColumn", { fg = p.faint })
hl("GrugFarResultsActionMessage", { fg = p.accent })

hl("RenderMarkdownH1Bg", { bg = "#2e3d38", bold = true })
hl("RenderMarkdownH2Bg", { bg = "#2e3d38", bold = true })
hl("RenderMarkdownH3Bg", { fg = p.text_dim, bold = true })
hl("RenderMarkdownH4Bg", { fg = p.text_dim, bold = true })
hl("RenderMarkdownH5Bg", { fg = p.text_dim, bold = true })
hl("RenderMarkdownH6Bg", { fg = p.text_dim, bold = true })
hl("RenderMarkdownBullet", { fg = p.accent })
hl("RenderMarkdownDash", { fg = p.surface_3 })
hl("RenderMarkdownQuote", { fg = p.subtle })
hl("RenderMarkdownCode", { bg = p.bg_dark })
hl("RenderMarkdownCodeBorder", { fg = p.surface_3, bg = p.bg_dark })
hl("RenderMarkdownCodeInline", { fg = p.plum, bg = p.surface_2 })
hl("RenderMarkdownTableHead", { fg = p.text_dim, bold = true })
hl("RenderMarkdownTableRow", { fg = p.text_dim })
hl("RenderMarkdownSuccess", { fg = p.success })
hl("RenderMarkdownInfo", { fg = p.link })
hl("RenderMarkdownHint", { fg = p.hint })
hl("RenderMarkdownWarn", { fg = p.warn })
hl("RenderMarkdownError", { fg = p.danger })

local todo = {
  TODO = p.link,
  FIX = p.danger,
  HACK = p.warn,
  WARN = p.warn,
  PERF = p.plum,
  NOTE = p.hint,
  TEST = p.success,
}

for name, color in pairs(todo) do
  hl("TodoBg" .. name, { fg = p.bg, bg = color, bold = true })
  hl("TodoFg" .. name, { fg = color })
  hl("TodoSign" .. name, { fg = color })
end

-- Scholia draws its comment boxes with Hunk's note chrome: the hint teal for
-- the sign, a faint frame that is quiet against the code, and plum on the
-- selected box. The plugin links these to generic groups (DiagnosticHint,
-- Comment, Special, NonText); naming them here keeps the review reading as one
-- surface and stops a later change to a generic group from repainting it.
-- ScholiaRange is the anchored line, on the theme's own "this line matters"
-- shade -- the plugin reads CursorLine for that, and this makes it explicit.
hl("ScholiaSign", { fg = p.hint })
hl("ScholiaBody", { fg = p.subtle, italic = true })
hl("ScholiaReply", { fg = p.link })
hl("ScholiaOutdated", { fg = p.warn })
hl("ScholiaSelected", { fg = p.plum })
hl("ScholiaMeta", { fg = p.faint })
hl("ScholiaRange", { bg = p.cursorline })

hl("ComplMatchIns", { fg = p.warn })
link({ "ComplHint" }, "DiagnosticHint")
link({ "ComplHintMore" }, "DiagnosticHint")

hl("IlluminatedWordText", { bg = "#35353e" })
hl("IlluminatedWordRead", { bg = "#35353e" })
hl("IlluminatedWordWrite", { bg = "#35353e" })

vim.g.terminal_color_0 = p.surface_2
vim.g.terminal_color_1 = p.danger
vim.g.terminal_color_2 = p.success
vim.g.terminal_color_3 = p.warn
vim.g.terminal_color_4 = p.link
vim.g.terminal_color_5 = p.plum
vim.g.terminal_color_6 = p.teal
vim.g.terminal_color_7 = p.lavender
vim.g.terminal_color_8 = p.subtle
vim.g.terminal_color_9 = "#e4a79e"
vim.g.terminal_color_10 = "#9dc6b7"
vim.g.terminal_color_11 = "#e4c696"
vim.g.terminal_color_12 = "#c0cade"
vim.g.terminal_color_13 = "#cbc0dd"
vim.g.terminal_color_14 = "#afc8ca"
vim.g.terminal_color_15 = p.text
