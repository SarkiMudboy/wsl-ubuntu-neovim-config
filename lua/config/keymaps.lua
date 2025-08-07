local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Directory Nav
vim.keymap.set("n", "<C-b>", "<Cmd>Neotree toggle<CR>")

-- Nav Pane
keymap.set("n", "<C-h>", "<C-w>h", opts) -- Navigate Left
keymap.set("n", "<C-j>", "<C-w>j", opts) -- Navigate Down
keymap.set("n", "<C-k>", "<C-w>k", opts) -- Navigate Up
keymap.set("n", "<C-l>", "<C-w>l", opts) -- Navigate Right

keymap.set("n", "<leader>sv", ":vsplit<CR>", opts) -- Split vertically
keymap.set("n", "<leader>sh", ":split<CR>", opts) -- Split Horizontally

-- Comment string
vim.api.nvim_set_keymap("n", "<C-_>", "gcc", { noremap = false })
vim.api.nvim_set_keymap("v", "<C-_>", "gcc", { noremap = false })

-- Indentation
keymap.set("v", ">", ">gv")
keymap.set("v", "<", "<gv")

-- Move Lines up and Down
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "moves lines up in visual selection" })
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "moves lines down in visual selection" })

--Move up and down with buffer centered
keymap.set("n", "<C-d>", "<C-d>zz", { desc = "move down in buffer with cursor centered" })
keymap.set("n", "<C-u>", "<C-u>zz", { desc = "move up in buffer with cursor centered" })

-- paste without copying
vim.keymap.set("v", "p", '"_dp', opts)
vim.keymap.set("x", "<leader>p", [["_dP]])

-- clear search
vim.keymap.set("n", "<C-c>", ":nohl<CR>", { desc = "Clear search hl", silent = true })

-- Unmaps Q in normal mode
vim.keymap.set("n", "Q", "<nop>")

-- unload and discard current buffer without saving
keymap.set("n", "<leader>x", ":bd!<CR>", { desc = "unload current buffer" })

-- tab stuff (commented out for bufferline)
-- vim.keymap.set("n", "<leader>to", "<cmd>tabnew<CR>") --open new tab
-- vim.keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>") --close current tab
-- vim.keymap.set("n", "<Tab>", "<cmd>tabn<CR>") --go to next
-- vim.keymap.set("n", "<S-Tab>", "<cmd>tabp<CR>") --go to pre
-- vim.keymap.set("n", "<leader>n", "<cmd>tabnew %<CR>") --open current tab in new tab

keymap.set("n", "<Tab>", "<Cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
keymap.set("n", "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
keymap.set("n", "<leader><", "<Cmd>BufferLineMovePrev<CR>", { desc = "Move buffer left" })
keymap.set("n", "<leader>>", "<Cmd>BufferLineMoveNext<CR>", { desc = "Move buffer right" })
keymap.set("n", "<leader>bd", "<Cmd>bdelete<CR>", { desc = "Close buffer" })

--split management
vim.keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
-- split window vertically
vim.keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
-- split window horizontally
vim.keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
-- close current split window
vim.keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- resize
keymap.set("n", "<A-Up>", ":resize +5<CR>", opts)
keymap.set("n", "<A-Down>", ":resize -5<CR>", opts)
keymap.set("n", "<A-Left>", ":vertical resize +5<CR>", opts)
keymap.set("n", "<A-Right>", ":vertical resize -5<CR>", opts)

-- select word under cursor
keymap.set("n", "W", "viw", { noremap = true, silent = true, desc = "Select word under cursor" })

-- scroll horizontally
keymap.set("n", "z<Right>", "60zl", { desc = "Scroll 20 characters to the right" })
keymap.set("n", "z<Left>", "60zh", { desc = "Scroll 20 characters to the left" })
