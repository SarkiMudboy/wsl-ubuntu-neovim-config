require("config")
require("alpha").setup(require("alpha.themes.dashboard").config)

vim.api.nvim_create_autocmd("VimLeave", {
	pattern = "*",
	callback = function()
		vim.opt.guicursor = "a:hor20-Cursor-blinkwait500-blinkon300-blinkoff300"
	end,
})
