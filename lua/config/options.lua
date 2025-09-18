vim.g.mapleader =
" "                               -- change leader to a space vim.g.maplocalleader = " "        -- change localleader to a space

vim.g.loaded_netrw = 1            -- disable netrw search
vim.g.loaded_netrwPlugin = 1      -- disable netrw search

vim.opt.backup = false            -- creates a backup file
vim.opt.clipboard = "unnamedplus" -- allows neovim to access the system clipboard
vim.opt.hlsearch = true           -- highlight all matches on previous search pattern
vim.opt.ignorecase = true         -- ignore case in search patterns
vim.opt.mouse = "a"               -- allow the mouse to be used in neovim
vim.opt.showmode = false          -- we don't need to see things like -- INSERT -- anymore
vim.opt.showtabline = 1           -- always show tabs
vim.opt.smartcase = true          -- smart case (do not ignore case when capitalized)
vim.opt.smartindent = true        -- make indenting smarter again
vim.opt.swapfile = false          -- creates a swapfile
vim.opt.undofile = true           -- enable persistent undo
vim.opt.updatetime = 2000         -- faster completion (4000ms default)
vim.opt.writebackup = false       -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
vim.opt.shiftwidth = 4            -- the number of spaces inserted for each indentation
vim.opt.cursorline = false        -- highlight the current line
vim.opt.number = true             -- set numbered lines
vim.opt.relativenumber = true     -- set relative numbered lines
vim.opt.breakindent = true        -- wrap lines with indent
vim.opt.numberwidth = 4           -- set number column width to 2 {default 4}
vim.opt.wrap = true
vim.opt.showcmd = false           -- Don't show the command in the last line
vim.opt.ruler = true              -- Don't show the ruler
vim.opt.title = true              -- set the title of window to the value of the titlestring
vim.opt.tabstop = 4               -- insert 4 spaces for a tab
vim.opt.laststatus = 3            -- Always display the status line
vim.opt.termguicolors = true

vim.filetype.add({
  extension = {
    env = "dotenv",
  },
  filename = {
    [".env"] = "dotenv",
    ["env"] = "dotenv",
  },
  pattern = {
    ["[jt]sconfig.*.json"] = "jsonc",
    ["%.env%.[%w_.-]+"] = "dotenv",
  },
})
