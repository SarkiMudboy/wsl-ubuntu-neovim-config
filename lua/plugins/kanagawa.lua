local config = function()
	require("kanagawa").setup({
		compile = false, -- enable compiling the colorscheme
		undercurl = true, -- enable undercurls
		commentStyle = { italic = true },
		functionStyle = {},
		keywordStyle = { italic = true },
		statementStyle = { bold = true },
		typeStyle = {},
		transparent = false, -- do not set background color
		dimInactive = false, -- dim inactive window `:h hl-NormalNC`
		terminalColors = true, -- define vim.g.terminal_color_{0,17}
		colors = { -- add/modify theme and palette colors
			palette = {},
			theme = { wave = {}, lotus = {}, dragon = {}, all = { ui = { bg_gutter = "none" } } },
		},
		overrides = function(colors)
			local theme = colors.theme
			return {
				TelescopeTitle = { fg = theme.ui.special, bold = true },
				TelescopePromptNormal = { bg = theme.ui.bg_p1 },
				TelescopePromptBorder = { fg = theme.ui.bg_p1, bg = theme.ui.bg_p1 },
				TelescopeResultsNormal = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m1 },
				TelescopeResultsBorder = { fg = theme.ui.bg_m1, bg = theme.ui.bg_m1 },
				TelescopePreviewNormal = { bg = theme.ui.bg_dim },
				TelescopePreviewBorder = { bg = theme.ui.bg_dim, fg = theme.ui.bg_dim },
			}
		end,
		theme = "wave", -- Load "wave" theme
		background = { -- map the value of 'background' option to a theme
			dark = "dragon", -- try "dragon" !
			light = "lotus",
		},
	})
	-- local error = vim.api.nvim_get_hl(0, { name = "PreProc" })
	vim.cmd("colorscheme kanagawa")
	vim.api.nvim_set_hl(0, "DiagnosticError", { link = "Removed" })
	vim.api.nvim_set_hl(0, "DiagnosticFloatingError", { link = "Removed" })

	-- Change underline color for LSP error
	vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { link = "Removed" })
	vim.api.nvim_set_hl(0, "SpellBad", { link = "PreProc" })

	-- Change error diagnostic sign
	vim.api.nvim_set_hl(0, "DiagnosticSignError", { link = "PreProc" })

	-- vim.cmd("highlight TelescopeBorder guibg=NONE")
	-- vim.cmd("highlight TelescopeTitle guibg=NONE")
end

return {
	"rebelot/kanagawa.nvim",
	lazy = false,
	priority = 800,
	config = config,
}
