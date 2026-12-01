local colors = {
	background_alt = "#151f32",
	separator = "#3A3D42",
	blue = "#7AA2C7",
	cyan = "#9FB7C9",
	teal = "#8FAFA5",
	purple = "#C98BCB",
	yellow = "#E0C47F",
	gold = "#E3E3A5",
	string = "#D99A7C",
	green = "#73A35E",
	red = "#E06C75",
	muted = "#858B94",
}

local function apply_theme()
	local highlights = {
		AsciiDocTitle1 = { fg = colors.gold, bg = colors.background_alt, bold = true },
		AsciiDocTitle2 = { fg = colors.blue, bold = true },
		AsciiDocTitle3 = { fg = colors.cyan, bold = true },
		AsciiDocTitle4 = { fg = colors.purple, bold = true },
		AsciiDocTitle5 = { fg = colors.teal, bold = true },
		AsciiDocListOrdered = { fg = colors.gold, bold = true },
		AsciiDocListBullet = { fg = colors.blue, bold = true },
		AsciiDocListNested = { fg = colors.teal },
		AsciiDocCode = { bg = colors.background_alt },
		AsciiDocCodeBorder = { fg = colors.separator },
		AsciiDocInlineCode = { fg = colors.string, bg = colors.background_alt },
		AsciiDocLink = { fg = colors.blue, underline = true },
		AsciiDocHighlight = { fg = "#0d1420", bg = colors.gold, bold = true },
		AsciiDocQuote = { fg = colors.cyan, bg = colors.background_alt, italic = true },
		AsciiDocInfo = { fg = colors.blue, bold = true },
		AsciiDocTip = { fg = colors.green, bold = true },
		AsciiDocAccent = { fg = colors.purple, bold = true },
		AsciiDocCaution = { fg = colors.red, bold = true },
		AsciiDocWarning = { fg = colors.yellow, bold = true },
		AsciiDocMuted = { fg = colors.muted },
		["@markup.strong.asciidoc_inline"] = { fg = colors.gold, bold = true },
		["@markup.italic.asciidoc_inline"] = { fg = colors.purple, italic = true },
		["@markup.raw.asciidoc_inline"] = { fg = colors.string, bg = colors.background_alt },
		["@markup.link.url.asciidoc_inline"] = { fg = colors.blue, underline = true },
	}

	for group, style in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, style)
	end
end

apply_theme()
vim.api.nvim_create_autocmd("ColorScheme", { callback = apply_theme })
