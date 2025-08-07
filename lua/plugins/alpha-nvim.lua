return {
	"goolord/alpha-nvim",
	lazy = true,
	config = function()
		-- require("alpha").setup(require("alpha.themes.dashboard").config)

		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		-- -- Set header
		-- dashboard.section.header.val = {
		-- 	"                                                     ",
		-- 	"  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
		-- 	"  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
		-- 	"  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
		-- 	"  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
		-- 	"  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
		-- 	"  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
		-- 	"                                                     ",
		-- }

		dashboard.section.header.val = {
			[[    __  ___          ____               ]],
			[[   /  |/  /_  ______/ / /_  ____  __  __]],
			[[  / /|_/ / / / / __  / __ \/ __ \/ / / / ]],
			[[ / /  / / /_/ / /_/ / /_/ / /_/ / /_/ / ]],
			[[/_/  /_/\__,_/\__,_/_.___/\____/\__, /  ]],
			[[                               /____/  ]],
		}

		dashboard.section.header.opts = {
			hl = "DashboardHeader",
			position = "center",
		}
		-- Send config to alpha
		alpha.setup(dashboard.opts)

		vim.api.nvim_set_hl(0, "DashboardHeader", { fg = "#d0bcaf" })
		-- vim.api.nvim_set_hl(0, "DashboardHeader", { fg = "#89b4fa" })

		-- Disable folding on alpha buffer
		vim.cmd([[
    autocmd FileType alpha setlocal nofoldenable
]])
	end,
}
