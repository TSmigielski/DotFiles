-- Ctrl+HJKL movement
vim.keymap.set({"i","n"}, "<C-h>", "<Left>")
vim.keymap.set({"i","n"}, "<C-l>", "<Right>")
vim.keymap.set("i", "<C-j>", "<C-o>g<Down>")
vim.keymap.set("i", "<C-k>", "<C-o>g<Up>")
vim.keymap.set("n", "<C-j>", "g<Down>")
vim.keymap.set("n", "<C-k>", "g<Up>")

-- Move between windows
vim.keymap.set("n", "<A-h>", "<C-w>h")
vim.keymap.set("n", "<A-j>", "<C-w>j")
vim.keymap.set("n", "<A-k>", "<C-w>k")
vim.keymap.set("n", "<A-l>", "<C-w>l")

-- Move selected lines
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", SDesc("Move selected text down a line"))
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", SDesc("Move selected text up a line"))

-- Terminal mode
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

-- Tabs
vim.keymap.set("n", "<leader>tc", ":tabclose<CR>", SDesc("Close tab"))
vim.keymap.set("n", "<leader>tn", ":tabnext<CR>", SDesc("Next tab"))
vim.keymap.set("n", "<leader>tp", ":tabprevious<CR>", SDesc("Previous tab"))

-- QOL
vim.keymap.set("v", "<C-c>", "<esc>")
vim.keymap.set("n", "Q", "<nop>") -- Disable Q
vim.keymap.set("n", "J", "mzJ`z") -- Keep cursor in place during J
vim.keymap.set({"n","v"}, "<leader>y", [["+y]], Desc("Yank into system clipboard"))
vim.keymap.set("n", "ghs", ":help <C-r><C-w><CR>", Desc("Goto help files (bottom)"))
vim.keymap.set("n", "ghh", ":vert help <C-r><C-w><CR>", Desc("Goto help files (right)"))
vim.keymap.set("n", "<leader>q", "<Cmd>copen<CR>", Desc("Open quickfix list"))
vim.keymap.set("n", "<leader>Q", "<Cmd>cclose<CR>", Desc("Close quickfix list"))
vim.keymap.set("n", "<leader>h", "<Cmd>set hlsearch!<CR>", Desc("Toggle search highlight"))
