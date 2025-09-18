-- Buffers
vim.keymap.set("n", "<leader>U", "::bufdo bd<CR>") --close all

-- Windows
vim.keymap.set("n", "<F5>", ":resize +2<CR>")
vim.keymap.set("n", "<F6>", ":resize -2<CR>")
vim.keymap.set("n", "<F7>", ":vertical resize +2<CR>")
vim.keymap.set("n", "<F8>", ":vertical resize -2<CR>")

-- Lua
vim.keymap.set("n", "<space><space>x", "<cmd>source %<CR>")
vim.keymap.set("n", "<space>x", ":.lua<CR>")
vim.keymap.set("v", "<space>x", ":lua<CR>")

-- Telescope
vim.keymap.set("n", "<M-j>", "<cmd>cnext<CR>")
vim.keymap.set("n", "<M-k>", "<cmd>cprev<CR>")

-- Open Oil (file operations)
vim.keymap.set("n", "-", "<cmd>Oil<CR>")
