return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
		"MunifTanjim/nui.nvim",
		-- Optional image support for file preview: See `# Preview Mode` for more information.
		-- {"3rd/image.nvim", opts = {}},
		-- OR use snacks.nvim's image module:
		-- "folke/snacks.nvim",
	},
	lazy = false, -- neo-tree will lazily load itself
	-- -@module "neo-tree"
	config = function()
		vim.keymap.set("n", "<C-n>", "<Cmd>Neotree reveal left<CR>")
		require("neo-tree").setup({
			popup_border_style = "NC",
			filesystem = {
				filtered_items = {
					visible = true,
					hide_dotfiles = false,
					hide_gitignored = false,
				},
			},
		})
	end,
	opts = {
		-- add options here
	},
}
