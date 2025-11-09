--Enable highlight on search
vim.o.hlsearch = true

-- Visual Settings
vim.opt.relativenumber = true
vim.wo.number = true
vim.o.mouse = 'a'

-- Enable system shared clipboard
vim.o.clipboard = 'unnamedplus'

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.wo.signcolumn = 'yes'

-- Decrease update time
vim.o.updatetime = 250
vim.o.timeoutlen = 300

vim.o.completeopt = 'menu,longest'

vim.o.termguicolors = true

vim.opt.backup = false

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true


--vim.g.transparent_enabled = 1
