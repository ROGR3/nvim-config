local opts = {noremap = true, silent = true}

local keymap = vim.api.nvim_set_keymap

keymap("", '<Space>', '<Nop>', opts)

-- File management
keymap('n', '<C-e>', ':E<CR>', opts)
keymap('n', '<C-s>', ':w<CR>', opts)
keymap('n', '<C-q>', ':q<CR>', opts)

-- Window navigation
keymap('n', '<C-h>', '<C-w>h', opts)
keymap('n', '<C-j>', '<C-w>j', opts)
keymap('n', '<C-k>', '<C-w>k', opts)
keymap('n', '<C-l>', '<C-w>l', opts)

keymap('n', '<C-t>', ':vsplit<CR>', opts)
keymap('n', '<C-t>t', ':split<CR>', opts)

keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)
keymap("n", "<C-Up>", ":resize -2<CR>", opts)
keymap("n", "<C-Down>", ":resize +2<CR>", opts)

-- Text editing
keymap("n", "<A-Up>", ":m-2<CR>==", opts)
keymap("n", "<A-Down>", ":m+<CR>==", opts)
keymap("v", "<A-Up>", ":m-2<CR>", opts)
keymap("v", "<A-Down>", ":m'>+<CR>", opts)
-- write command for simulating control-d as select all and change it to something with :%s/selected/new
keymap("v", "<C-d>", 'y:%s/<C-r>"/<C-r>"/g<CR>', opts)

-- Code runner
keymap('n', '<leader>r', ':.w !python<CR>', opts)
keymap('n', '<leader>rr', ':!python %:p<CR>', opts)

-- Telescope
keymap("n", "<leader>ff", ":Telescope find_files<CR>", opts)
keymap("n", "<leader>fg", ":Telescope live_grep<CR>", opts)
keymap("n", "<leader>fb", ":Telescope buffers<CR>", opts)
keymap("n", "<leader>fh", ":Telescope help_tags<CR>", opts)

-- Debugging
keymap('n', '<leader>db', ":DapToggleBreakpoint<CR>", opts)
keymap('n', '<leader>dc', ":DapContinue<CR>", opts)
