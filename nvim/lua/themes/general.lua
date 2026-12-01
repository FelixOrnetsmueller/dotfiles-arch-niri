vim.o.background = "dark"

local palette = {
	background = "#0d1420",
	background_alt = "#151f32",
	panel = "#131d2c",
	foreground = "#D7D9DC",
	muted = "#858B94",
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
	builtin = "#D97575",
}

local function apply_palette()
	local highlights = {
		Normal = { fg = palette.foreground, bg = palette.background },
		NormalNC = { fg = palette.foreground, bg = palette.background },
		EndOfBuffer = { fg = palette.background, bg = palette.background },
		CursorLine = { bg = palette.background_alt },
		CursorLineNr = { fg = palette.foreground, bg = palette.background_alt, bold = true },
		LineNr = { fg = palette.muted, bg = palette.background },
		SignColumn = { bg = palette.background },
		StatusLine = { fg = palette.foreground, bg = palette.panel },
		StatusLineNC = { fg = palette.muted, bg = palette.panel },
		WinSeparator = { fg = palette.separator, bg = palette.background },
		VertSplit = { fg = palette.separator, bg = palette.background },
		NormalFloat = { fg = palette.foreground, bg = palette.panel },
		FloatBorder = { fg = palette.blue, bg = palette.panel },
		Pmenu = { fg = palette.foreground, bg = palette.panel },
		PmenuSel = { fg = palette.foreground, bg = "#34485B", bold = true },
		Visual = { bg = "#34485B" },
		Search = { fg = palette.background, bg = palette.yellow },
		IncSearch = { fg = palette.background, bg = palette.gold },
		MatchParen = { fg = palette.foreground, bg = "#3A414A", bold = true },
		LspCodeLens = { fg = palette.muted },
		DiagnosticError = { fg = palette.red },
		DiagnosticWarn = { fg = palette.yellow },
		DiagnosticInfo = { fg = palette.blue },
		DiagnosticHint = { fg = palette.muted },

		-- Shared syntax colors; language files can specialize these further.
		Comment = { fg = palette.green },
		["@comment"] = { fg = palette.green },
		["@keyword"] = { fg = palette.purple },
		["@type"] = { fg = palette.yellow },
		["@function"] = { fg = palette.gold },
		["@method"] = { fg = palette.gold },
		["@string"] = { fg = palette.string },
		["@number"] = { fg = palette.teal },
		["@boolean"] = { fg = palette.yellow },
		["@variable.builtin"] = { fg = palette.builtin },
		["@property"] = { fg = palette.cyan },
		["@operator"] = { fg = palette.foreground },
	}

	for group, style in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, style)
	end
end

apply_palette()
vim.api.nvim_create_autocmd("ColorScheme", { callback = apply_palette })
vim.opt.number = true
vim.opt.relativenumber = true

vim.diagnostic.config({
    virtual_text = {
        enabled = true,
        prefix = '●', -- oder ■ ▶ ✘
        spacing = 4,
    },
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = 'rounded',
        source = true,
        focusable = false,
    },
})
vim.opt.clipboard = 'unnamedplus'
