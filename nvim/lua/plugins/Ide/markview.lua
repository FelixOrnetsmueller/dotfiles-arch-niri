return {
	{
		"OXY2DEV/markview.nvim",
		lazy = false,
		opts = {
			preview = {
				filetypes = { "asciidoc" },
			},
			asciidoc = {
				section_titles = {
					title_1 = { sign = "◆ ", hl = "AsciiDocTitle1" },
					title_2 = { sign = "◇ ", hl = "AsciiDocTitle2" },
					title_3 = { icon = "▸ ", hl = "AsciiDocTitle3" },
					title_4 = { icon = "· ", hl = "AsciiDocTitle4" },
					title_5 = { icon = "· ", hl = "AsciiDocTitle5" },
				},
				list_items = {
					marker_dot = {
						text = function(_, item)
							return string.format("%d.", item.n)
						end,
						hl = "AsciiDocListOrdered",
					},
					marker_minus = { text = "•", hl = "AsciiDocListBullet" },
					marker_star = { text = "◦", hl = "AsciiDocListNested" },
				},
				code_blocks = {
					border_hl = "AsciiDocCodeBorder",
					info_hl = "AsciiDocMuted",
					label_hl = "AsciiDocAccent",
					default = { block_hl = "AsciiDocCode", pad_hl = "AsciiDocCode" },
				},
				delimited_blocks = { hl = "AsciiDocCode" },
				block_quotes = {
					default = { border = "▌", hl = "AsciiDocQuote" },
				},
				admonitions = {
					default = { icon = "ℹ ", hl = "AsciiDocInfo" },
					tip = { icon = "✓ ", hl = "AsciiDocTip" },
					important = { icon = "! ", hl = "AsciiDocAccent" },
					caution = { icon = "⚠ ", hl = "AsciiDocCaution" },
					warn = { icon = "⚠ ", hl = "AsciiDocWarning" },
				},
			},
			asciidoc_inline = {
				monospaces = {
					enable = true,
					hl = "AsciiDocInlineCode",
					padding_left = " ",
					padding_right = " ",
				},
				highlights = { enable = true, default = { hl = "AsciiDocHighlight" } },
				uris = { enable = true, default = { icon = "↗ ", hl = "AsciiDocLink" } },
			},
		},
		keys = {
			{
				"<leader>ta",
				"<cmd>Markview toggle<cr>",
				desc = "Toggle AsciiDoc Rendering",
			},
		},
	},
}
