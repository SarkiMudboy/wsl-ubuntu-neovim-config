local opt = vim.opt

--Tab/Indent
opt.tabstop = 2 -- 2 spaces for tab
opt.shiftwidth = 2 -- how far should nested indents be?
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true -- indent
opt.wrap = false -- no wrap

-- Search
opt.incsearch = true
opt.ignorecase = true -- ignore case during search
opt.smartcase = true
opt.hlsearch = false

--Appearance
opt.number = true
opt.relativenumber = true -- show line numbers
opt.termguicolors = true -- colors in the terminal (some plugins req it)
-- opt.colorcolumn = "100"
opt.signcolumn = "yes"
opt.cmdheight = 1 -- command bar height
opt.scrolloff = 10 -- scroll wen off by 10 lines
opt.completeopt = "menuone,noinsert,noselect" -- auto complete behaviour (one aval, no autofill)
opt.winborder = nil -- or vim.o.winborder = ''

-- Behaviour
opt.hidden = true -- change buffers without saving
opt.errorbells = false -- annoying sounds wen errors
opt.swapfile = true -- No swap files
opt.backup = false -- No backup files
opt.undodir = vim.fn.expand("~/.vim/undodir")
opt.undofile = true -- add undo file
opt.backspace = "indent,eol,start" -- backspace behaviour
opt.splitright = true -- vertical split
opt.splitbelow = true -- horizontal split
opt.autochdir = false -- auto change dir NO?
opt.iskeyword:append("-") -- hyphenated words are treated as whole during multiselect
opt.mouse:append("a") -- Mouse available in (INSERT, VISUAL, NORMAL) MODE
opt.clipboard:append("unnamedplus") -- copy text btw sys clipboard
opt.modifiable = true -- can modify current buffer
opt.guicursor =
	"n-v-c:block,i-ci-ve:block,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175" -- cursor style
opt.encoding = "UTF-8" -- current buff encoding

-- Enable folding ( setup in nvim-ufo )
opt.foldenable = true -- Enable folding by default
opt.foldmethod = "expr" -- Default fold method (change as needed)
opt.foldlevel = 99 -- Open most folds by default
opt.foldcolumn = "0"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
