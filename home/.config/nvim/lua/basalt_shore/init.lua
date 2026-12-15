-- Basalt Shore colourscheme. Load with `:colorscheme basalt-shore`.
-- `background=dark` gives the dark theme, `background=light` the light variant.

local M = {}

local function highlights(c)
	return {
		-- Editor
		Normal = { fg = c.fg, bg = c.bg },
		NormalNC = { link = "Normal" },
		NormalFloat = { fg = c.fg, bg = c.bg },
		FloatBorder = { fg = c.border, bg = c.bg },
		FloatTitle = { fg = c.accent, bg = c.bg, bold = true },
		FloatFooter = { fg = c.fg_muted, bg = c.bg },
		WinSeparator = { fg = c.border },
		VertSplit = { link = "WinSeparator" },
		Cursor = { fg = c.accent_fg, bg = c.accent },
		lCursor = { link = "Cursor" },
		TermCursor = { link = "Cursor" },
		CursorLine = { bg = c.bg_line },
		CursorColumn = { link = "CursorLine" },
		ColorColumn = { bg = c.bg_float },
		LineNr = { fg = c.gutter },
		LineNrAbove = { link = "LineNr" },
		LineNrBelow = { link = "LineNr" },
		CursorLineNr = { fg = c.accent, bold = true },
		SignColumn = { bg = c.bg },
		FoldColumn = { fg = c.nontext, bg = c.bg },
		Folded = { fg = c.fg_muted, bg = c.bg_float },
		NonText = { fg = c.nontext },
		Whitespace = { fg = c.nontext },
		EndOfBuffer = { fg = c.bg },
		SpecialKey = { fg = c.nontext },
		Conceal = { fg = c.fg_muted },
		Directory = { fg = c.blue_bright },
		Title = { fg = c.accent, bold = true },
		MatchParen = { fg = c.accent, bg = c.bg_hover, bold = true },
		Visual = { bg = c.bg_visual },
		VisualNOS = { link = "Visual" },
		Search = { fg = c.fg, bg = c.bg_search },
		IncSearch = { fg = c.accent_fg, bg = c.accent },
		CurSearch = { link = "IncSearch" },
		Substitute = { fg = c.accent_fg, bg = c.yellow },
		QuickFixLine = { bg = c.accent_surface },

		StatusLine = { fg = c.fg, bg = c.bg_dark },
		StatusLineNC = { fg = c.fg_muted, bg = c.bg_dark },
		TabLine = { fg = c.fg_muted, bg = c.bg_dark },
		TabLineFill = { bg = c.bg_dark },
		TabLineSel = { fg = c.fg, bg = c.bg, bold = true },
		WinBar = { fg = c.fg_muted, bg = c.bg },
		WinBarNC = { fg = c.nontext, bg = c.bg },

		Pmenu = { fg = c.fg, bg = c.bg_float },
		PmenuSel = { fg = c.fg, bg = c.accent_surface, bold = true },
		PmenuSbar = { bg = c.bg_float },
		PmenuThumb = { bg = c.nontext },
		PmenuKind = { fg = c.blue_bright, bg = c.bg_float },
		PmenuExtra = { fg = c.fg_muted, bg = c.bg_float },
		PmenuMatch = { fg = c.accent, bold = true },
		WildMenu = { link = "PmenuSel" },

		ModeMsg = { fg = c.accent, bold = true },
		MsgArea = { fg = c.fg },
		MoreMsg = { fg = c.accent },
		Question = { fg = c.accent },
		ErrorMsg = { fg = c.red },
		WarningMsg = { fg = c.yellow },

		SpellBad = { sp = c.red, undercurl = true },
		SpellCap = { sp = c.yellow, undercurl = true },
		SpellLocal = { sp = c.blue, undercurl = true },
		SpellRare = { sp = c.magenta, undercurl = true },

		-- Syntax
		Comment = { fg = c.comment, italic = true },
		Constant = { fg = c.red_bright },
		String = { fg = c.yellow_bright },
		Character = { link = "String" },
		Number = { fg = c.red_bright },
		Boolean = { fg = c.red_bright },
		Float = { link = "Number" },
		Identifier = { fg = c.fg },
		Function = { fg = c.cyan },
		Statement = { fg = c.accent },
		Conditional = { fg = c.accent, italic = true },
		Repeat = { fg = c.accent, italic = true },
		Label = { fg = c.yellow },
		Operator = { fg = c.fg_muted },
		Keyword = { fg = c.accent, italic = true },
		Exception = { fg = c.accent, italic = true },
		PreProc = { fg = c.blue },
		Include = { fg = c.accent, italic = true },
		Define = { link = "PreProc" },
		Macro = { fg = c.blue },
		PreCondit = { link = "PreProc" },
		Type = { fg = c.blue_bright },
		StorageClass = { fg = c.accent, italic = true },
		Structure = { link = "Type" },
		Typedef = { link = "Type" },
		Special = { fg = c.cyan },
		SpecialChar = { fg = c.cyan },
		Tag = { fg = c.accent },
		Delimiter = { fg = c.fg_muted },
		SpecialComment = { fg = c.fg_muted, italic = true },
		Debug = { fg = c.red },
		Underlined = { underline = true },
		Ignore = { fg = c.nontext },
		Error = { fg = c.red },
		Todo = { fg = c.accent_fg, bg = c.yellow, bold = true },
		Added = { fg = c.accent },
		Changed = { fg = c.blue },
		Removed = { fg = c.red },

		-- Treesitter
		["@variable"] = { fg = c.fg },
		["@variable.builtin"] = { fg = c.red },
		["@variable.parameter"] = { fg = c.fg, italic = true },
		["@variable.member"] = { fg = c.magenta },
		["@property"] = { fg = c.magenta },
		["@constant"] = { link = "Constant" },
		["@constant.builtin"] = { fg = c.red_bright },
		["@constant.macro"] = { link = "Macro" },
		["@module"] = { fg = c.blue },
		["@module.builtin"] = { fg = c.blue },
		["@label"] = { link = "Label" },
		["@string"] = { link = "String" },
		["@string.documentation"] = { fg = c.comment, italic = true },
		["@string.escape"] = { fg = c.cyan },
		["@string.regexp"] = { fg = c.cyan },
		["@string.special"] = { fg = c.cyan },
		["@string.special.url"] = { fg = c.cyan, underline = true },
		["@character"] = { link = "Character" },
		["@character.special"] = { link = "SpecialChar" },
		["@number"] = { link = "Number" },
		["@boolean"] = { link = "Boolean" },
		["@type"] = { link = "Type" },
		["@type.builtin"] = { fg = c.blue_bright },
		["@type.definition"] = { link = "Type" },
		["@attribute"] = { fg = c.yellow },
		["@attribute.builtin"] = { fg = c.yellow },
		["@function"] = { link = "Function" },
		["@function.builtin"] = { fg = c.cyan },
		["@function.call"] = { link = "Function" },
		["@function.macro"] = { link = "Macro" },
		["@function.method"] = { link = "Function" },
		["@function.method.call"] = { link = "Function" },
		["@constructor"] = { fg = c.blue_bright },
		["@operator"] = { link = "Operator" },
		["@keyword"] = { link = "Keyword" },
		["@keyword.function"] = { link = "Keyword" },
		["@keyword.operator"] = { fg = c.accent },
		["@keyword.import"] = { link = "Include" },
		["@keyword.return"] = { link = "Keyword" },
		["@keyword.exception"] = { link = "Exception" },
		["@keyword.conditional"] = { link = "Conditional" },
		["@keyword.repeat"] = { link = "Repeat" },
		["@keyword.directive"] = { link = "PreProc" },
		["@punctuation"] = { link = "Delimiter" },
		["@punctuation.delimiter"] = { link = "Delimiter" },
		["@punctuation.bracket"] = { link = "Delimiter" },
		["@punctuation.special"] = { fg = c.cyan },
		["@comment"] = { link = "Comment" },
		["@comment.error"] = { fg = c.red, bold = true },
		["@comment.warning"] = { fg = c.yellow, bold = true },
		["@comment.todo"] = { link = "Todo" },
		["@comment.note"] = { fg = c.blue, bold = true },
		["@tag"] = { fg = c.accent },
		["@tag.builtin"] = { fg = c.accent },
		["@tag.attribute"] = { fg = c.blue_bright },
		["@tag.delimiter"] = { link = "Delimiter" },
		["@markup.heading"] = { fg = c.accent, bold = true },
		["@markup.strong"] = { bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.strikethrough"] = { strikethrough = true },
		["@markup.underline"] = { underline = true },
		["@markup.quote"] = { fg = c.fg_muted, italic = true },
		["@markup.link"] = { fg = c.cyan },
		["@markup.link.label"] = { fg = c.cyan },
		["@markup.link.url"] = { fg = c.cyan, underline = true },
		["@markup.raw"] = { fg = c.yellow_bright },
		["@markup.list"] = { fg = c.accent },
		["@markup.list.checked"] = { fg = c.accent },
		["@markup.list.unchecked"] = { fg = c.fg_muted },
		["@diff.plus"] = { link = "Added" },
		["@diff.minus"] = { link = "Removed" },
		["@diff.delta"] = { link = "Changed" },

		-- LSP semantic tokens
		["@lsp.type.namespace"] = { link = "@module" },
		["@lsp.type.parameter"] = { link = "@variable.parameter" },
		["@lsp.type.property"] = { link = "@property" },
		["@lsp.type.member"] = { link = "@variable.member" },
		["@lsp.type.enumMember"] = { link = "@constant" },
		["@lsp.type.interface"] = { link = "@type" },
		["@lsp.type.macro"] = { link = "@function.macro" },
		["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
		["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
		LspReferenceText = { bg = c.bg_hover },
		LspReferenceRead = { link = "LspReferenceText" },
		LspReferenceWrite = { link = "LspReferenceText" },
		LspInlayHint = { fg = c.comment, bg = c.bg_float },
		LspSignatureActiveParameter = { fg = c.accent, bold = true },
		LspCodeLens = { fg = c.comment },

		-- Diagnostics
		DiagnosticError = { fg = c.red },
		DiagnosticWarn = { fg = c.yellow },
		DiagnosticInfo = { fg = c.blue },
		DiagnosticHint = { fg = c.accent },
		DiagnosticOk = { fg = c.accent },
		DiagnosticVirtualTextError = { fg = c.red, bg = c.red_surface },
		DiagnosticVirtualTextWarn = { fg = c.yellow, bg = c.yellow_surface },
		DiagnosticVirtualTextInfo = { fg = c.blue, bg = c.blue_surface },
		DiagnosticVirtualTextHint = { fg = c.accent, bg = c.accent_surface },
		DiagnosticUnderlineError = { sp = c.red, undercurl = true },
		DiagnosticUnderlineWarn = { sp = c.yellow, undercurl = true },
		DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
		DiagnosticUnderlineHint = { sp = c.accent, undercurl = true },
		DiagnosticUnnecessary = { fg = c.comment },
		DiagnosticDeprecated = { strikethrough = true },

		-- Diff
		DiffAdd = { bg = c.accent_surface },
		DiffChange = { bg = c.blue_surface },
		DiffDelete = { fg = c.red, bg = c.red_surface },
		DiffText = { bg = c.bg_search, bold = true },
		diffAdded = { link = "Added" },
		diffRemoved = { link = "Removed" },
		diffChanged = { link = "Changed" },
		GitSignsAdd = { fg = c.accent },
		GitSignsChange = { fg = c.blue },
		GitSignsDelete = { fg = c.red },
		GitSignsCurrentLineBlame = { fg = c.comment, italic = true },
		DiagnosticVirtualLinesError = { fg = c.red, bg = c.red_surface },
		DiagnosticVirtualLinesWarn = { fg = c.yellow, bg = c.yellow_surface },
		DiagnosticVirtualLinesInfo = { fg = c.blue, bg = c.blue_surface },
		DiagnosticVirtualLinesHint = { fg = c.accent, bg = c.accent_surface },

		-- rainbow-delimiters (bracket depth)
		RainbowDelimiterYellow = { fg = c.yellow },
		RainbowDelimiterViolet = { fg = c.magenta },
		RainbowDelimiterBlue = { fg = c.blue },
		RainbowDelimiterGreen = { fg = c.accent },
		RainbowDelimiterCyan = { fg = c.cyan },
		RainbowDelimiterRed = { fg = c.red },
		RainbowDelimiterOrange = { fg = c.red_bright },

		-- blink.cmp
		BlinkCmpMenu = { link = "Pmenu" },
		BlinkCmpMenuBorder = { fg = c.border, bg = c.bg_float },
		BlinkCmpMenuSelection = { link = "PmenuSel" },
		BlinkCmpLabel = { fg = c.fg },
		BlinkCmpLabelMatch = { fg = c.accent, bold = true },
		BlinkCmpLabelDeprecated = { fg = c.comment, strikethrough = true },
		BlinkCmpLabelDetail = { fg = c.fg_muted },
		BlinkCmpLabelDescription = { fg = c.fg_muted },
		BlinkCmpSource = { fg = c.comment },
		BlinkCmpGhostText = { fg = c.comment },
		BlinkCmpDoc = { fg = c.fg, bg = c.bg_float },
		BlinkCmpDocBorder = { fg = c.border, bg = c.bg_float },
		BlinkCmpDocSeparator = { fg = c.border, bg = c.bg_float },
		BlinkCmpSignatureHelp = { fg = c.fg, bg = c.bg_float },
		BlinkCmpSignatureHelpBorder = { fg = c.border, bg = c.bg_float },
		BlinkCmpSignatureHelpActiveParameter = { link = "LspSignatureActiveParameter" },
		BlinkCmpKind = { fg = c.blue_bright },
		BlinkCmpKindFunction = { fg = c.cyan },
		BlinkCmpKindMethod = { fg = c.cyan },
		BlinkCmpKindConstructor = { fg = c.blue_bright },
		BlinkCmpKindKeyword = { fg = c.accent },
		BlinkCmpKindSnippet = { fg = c.yellow },
		BlinkCmpKindText = { fg = c.fg_muted },
		BlinkCmpKindVariable = { fg = c.fg },
		BlinkCmpKindField = { fg = c.magenta },
		BlinkCmpKindProperty = { fg = c.magenta },
		BlinkCmpKindConstant = { fg = c.red_bright },
		BlinkCmpKindEnumMember = { fg = c.red_bright },
		BlinkCmpKindModule = { fg = c.blue },
		BlinkCmpKindFile = { fg = c.fg_muted },
		BlinkCmpKindFolder = { fg = c.blue_bright },

		-- fzf-lua
		FzfLuaNormal = { link = "NormalFloat" },
		FzfLuaBorder = { link = "FloatBorder" },
		FzfLuaTitle = { link = "FloatTitle" },
		FzfLuaPreviewTitle = { link = "FloatTitle" },
		FzfLuaCursorLine = { link = "CursorLine" },
		FzfLuaHeaderText = { fg = c.yellow },
		FzfLuaHeaderBind = { fg = c.accent },
		FzfLuaPathColNr = { fg = c.blue },
		FzfLuaPathLineNr = { fg = c.accent },
		FzfLuaBufName = { fg = c.cyan },
		FzfLuaFzfMatch = { fg = c.accent },
		FzfLuaFzfPrompt = { fg = c.accent },
		FzfLuaFzfPointer = { fg = c.accent },
		FzfLuaFzfCursorLine = { fg = c.fg, bg = c.bg_line },
		FzfLuaFzfBorder = { fg = c.border },
		FzfLuaFzfSeparator = { fg = c.border },
		FzfLuaFzfGutter = { bg = c.bg },
		FzfLuaFzfInfo = { fg = c.fg_muted },
		FzfLuaFzfMarker = { fg = c.yellow },

		-- harpoon
		HarpoonWindow = { link = "NormalFloat" },
		HarpoonBorder = { link = "FloatBorder" },

		-- lazy.nvim / mason / fidget
		LazyNormal = { fg = c.fg, bg = c.bg_float },
		LazyButton = { fg = c.fg, bg = c.bg_control },
		LazyButtonActive = { fg = c.accent_fg, bg = c.accent, bold = true },
		LazyH1 = { fg = c.accent_fg, bg = c.accent, bold = true },
		LazySpecial = { fg = c.accent },
		LazyProgressDone = { fg = c.accent },
		LazyProgressTodo = { fg = c.nontext },
		MasonNormal = { fg = c.fg, bg = c.bg_float },
		MasonHeader = { fg = c.accent_fg, bg = c.accent, bold = true },
		MasonHighlight = { fg = c.accent },
		MasonHighlightBlock = { fg = c.accent_fg, bg = c.accent },
		MasonHighlightBlockBold = { fg = c.accent_fg, bg = c.accent, bold = true },
		MasonMuted = { fg = c.fg_muted },
		MasonMutedBlock = { fg = c.fg, bg = c.bg_control },
		FidgetTitle = { fg = c.accent, bold = true },
		FidgetTask = { fg = c.fg_muted },
	}
end

-- oil-git-status: same colours as gitsigns, for staged and unstaged columns.
local function oil_git_status(c, hl)
	local by_status = {
		Added = c.accent,
		Untracked = c.accent,
		Copied = c.accent,
		Modified = c.blue,
		TypeChanged = c.blue,
		Renamed = c.yellow,
		Deleted = c.red,
		Unmerged = c.red,
		Ignored = c.comment,
	}
	for status, colour in pairs(by_status) do
		for _, column in ipairs({ "Index", "WorkingTree" }) do
			hl["OilGitStatus" .. column .. status] = { fg = colour, bold = status == "Unmerged" }
		end
	end
	return hl
end

local function terminal_colours(c)
	-- ANSI 0-15 for :terminal. Normal slots use the theme's colours; the
	-- black/white and bright slots are derived from its greys and accents.
	local dark = vim.o.background ~= "light"
	local colours = {
		dark and c.bg_raised or c.fg, -- 0 black
		c.red, -- 1 red
		c.accent, -- 2 green (mint)
		c.yellow, -- 3 yellow
		c.blue, -- 4 blue
		c.magenta, -- 5 magenta
		c.cyan, -- 6 cyan
		dark and c.fg or c.bg_hover, -- 7 white
		dark and c.comment or c.fg_muted, -- 8 bright black
		c.red_bright, -- 9
		c.mint_bright, -- 10
		c.yellow_bright, -- 11
		c.blue_bright, -- 12
		c.magenta_bright, -- 13
		c.cyan_bright, -- 14
		dark and c.fg_bright or c.bg_raised, -- 15
	}
	for i, colour in ipairs(colours) do
		vim.g["terminal_color_" .. (i - 1)] = colour
	end
end

function M.load()
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end
	vim.o.termguicolors = true
	vim.g.colors_name = "basalt-shore"

	local c = require("basalt_shore.palette").get()
	for group, spec in pairs(oil_git_status(c, highlights(c))) do
		vim.api.nvim_set_hl(0, group, spec)
	end
	terminal_colours(c)
end

return M
