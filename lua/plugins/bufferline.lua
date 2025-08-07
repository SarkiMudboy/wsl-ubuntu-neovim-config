return {
	"akinsho/bufferline.nvim",
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		-- vim.api.nvim_set_hl(0, "BufferLineOffsetSeparator", { bg = "none" })
		require("bufferline").setup({
			highlights = {
				fill = {
					link = "Normal",
				},
				buffer_selected = {
					fg = vim.api.nvim_get_hl(0, { name = "Statement" }).fg,
					bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
					-- bg = "none",
					bold = true,
				},
				background = {
					fg = vim.api.nvim_get_hl(0, { name = "Number" }).bg,
					bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
				},
				close_button = {
					bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
				},
				offset_separator = {
					fg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
					bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
				},
				-- tab = { bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg },
				tab_selected = { bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg },
				tab_separator = { bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg },
				tab_close = { bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg },
				close_button_visible = { bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg },
				close_button_selected = { bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg },
				separator = {
					fg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
					bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
				},
				separator_visible = {
					fg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
					bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
				},
				separator_selected = {
					fg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
					bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg,
				},
				indicator_visible = { bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg },
				indicator_selected = { bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg },
			},
			options = {
				transparent = true,
				diagnostics = "nvim_lsp",
				seperator_style = "",
				offsets = {
					{
						filetype = "neo-tree",
						text = "📁",
						text_align = "left",
						highlight = "CursorLineSign",
						separator = false,
					},
				},
				diagnostics_indicator = function(count, level, diagnostics_dict, context)
					-- local icon = level:match("error") and " " or " "
					local icon = level:match("error") and "✕ " or "! "
					return " " .. icon .. count
				end,
			},
		})
	end,
}
