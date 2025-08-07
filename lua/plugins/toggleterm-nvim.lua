-- Escape from terminal mode
vim.keymap.set("t", "<esc><esc>", "<C-\\><C-n>")

-- Shared state
local state = {
	buf = -1,
	win = -1,
	mode = nil, -- "float" | "vertical" | "horizontal"
}

-- Get current buffer Normal & Border colors
local function get_current_colors()
	local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
	local border = vim.api.nvim_get_hl(0, { name = "FloatBorder", link = false })
	local bg = normal.bg and string.format("#%06x", normal.bg) or "#000000"
	local fg = border.fg and string.format("#%06x", border.fg) or "#ffffff"
	return bg, fg
end

-- Create floating terminal window
local function open_floating(opts)
	opts = opts or {}
	local width = opts.width or math.floor(vim.o.columns * 0.8)
	local height = opts.height or math.floor(vim.o.lines * 0.8)

	-- Calculate the position to center the window

	local col = math.floor((vim.o.columns - width) / 2)
	local row = math.floor((vim.o.lines - height) / 2)

	local buf = nil
	if vim.api.nvim_buf_is_valid(opts.buf) then
		buf = opts.buf
	else
		buf = vim.api.nvim_create_buf(false, true) -- No file, scratch buffer
	end

	-- local buf = vim.api.nvim_create_buf(false, true)

	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		col = col,
		row = row,
		style = "minimal",
		border = "rounded",
	})

	-- Set highlight groups based on current buffer
	local bg, fg = get_current_colors()
	vim.api.nvim_set_hl(0, "MyTermFloat", { bg = bg })
	vim.api.nvim_set_hl(0, "MyTermBorder", { fg = fg, bg = bg })

	vim.api.nvim_set_option_value("winhighlight", "Normal:MyTermFloat,FloatBorder:MyTermBorder", { win = win })

	state.buf = buf
	state.win = win
	state.mode = "float"
end

-- Create vertical split terminal
local function open_vertical(opts)
	vim.cmd("vsplit")
	state.win = vim.api.nvim_get_current_win()
	if vim.api.nvim_buf_is_valid(opts.buf) then
		state.buf = opts.buf
	else
		state.buf = vim.api.nvim_create_buf(false, true) -- No file, scratch buffer
	end
	-- state.buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_win_set_buf(state.win, state.buf)
	state.mode = "vertical"
end

-- Create horizontal split terminal
local function open_horizontal(opts)
	vim.cmd("split")
	state.win = vim.api.nvim_get_current_win()

	if vim.api.nvim_buf_is_valid(opts.buf) then
		state.buf = opts.buf
	else
		state.buf = vim.api.nvim_create_buf(false, true) -- No file, scratch buffer
	end
	-- state.buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_win_set_buf(state.win, state.buf)
	state.mode = "horizontal"
end

-- Toggle terminal visibility per mode
local function toggle_terminal(mode)
	if vim.api.nvim_win_is_valid(state.win) and state.mode == mode then
		vim.api.nvim_win_hide(state.win)
		-- state.win = -1
		-- state.mode = nil
	else
		if mode == "float" then
			open_floating({ buf = state.buf })
		elseif mode == "vertical" then
			open_vertical({ buf = state.buf })
		elseif mode == "horizontal" then
			open_horizontal({ buf = state.buf })
		end
		if vim.bo[state.buf].buftype ~= "terminal" then
			vim.cmd("terminal")
		end

		vim.schedule(function()
			if vim.api.nvim_win_is_valid(state.win) then
				vim.api.nvim_set_current_win(state.win)
				vim.cmd("startinsert")
			end
		end)
	end
end

-- Define user commands
vim.api.nvim_create_user_command("Floaterminal", function()
	toggle_terminal("float")
end, {})
vim.api.nvim_create_user_command("VTerm", function()
	toggle_terminal("vertical")
end, {})
vim.api.nvim_create_user_command("HTerm", function()
	toggle_terminal("horizontal")
end, {})

-- Keymaps
vim.keymap.set({ "n", "t" }, "<C-t>", function()
	toggle_terminal("float")
end)
vim.keymap.set("n", "<leader>tv", function()
	toggle_terminal("vertical")
end)
vim.keymap.set("n", "<leader>th", function()
	toggle_terminal("horizontal")
end)
return {}
