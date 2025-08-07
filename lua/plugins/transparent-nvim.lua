return {
	"xiyaowong/transparent.nvim",
	lazy = false,
	config = function()
		require("transparent").clear_prefix("BufferLine")
	end,
}
