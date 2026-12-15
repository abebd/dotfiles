--leader need to be set top of this file
vim.g.mapleader = ","
vim.g.maplocalleader = ","

vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrw = 1

require("config.lazy")
require("config.keybinds")

require("mason").setup()
require("mason-lspconfig").setup()

require("powershell_es")
require("custom_functions")

local host = vim.uv.os_gethostname()

if host == "" then
    vim.o.shell = "pwsh.exe"
    vim.o.shell = "pwsh.exe"
    vim.o.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
    vim.o.shellquote = ""
    vim.o.shellxquote = ""
    vim.o.shellpipe = "| Out-File -Encoding UTF8 %s"
    vim.o.shellredir = "| Out-File -Encoding UTF8 %s"

elseif host:match("thunderfury") then
    vim.o.shell = "bash"
end

vim.opt.number = true           -- Show line numbers
vim.opt.relativenumber = true   -- Relative line numbers (great for jumping around)
vim.opt.shiftwidth = 4          -- Size of an indent
vim.opt.tabstop = 4             -- Number of spaces tabs count for
vim.opt.expandtab = true        -- Turn tabs into spaces
vim.opt.updatetime = 300        -- Snappier diagnostics/hover response
vim.o.expandtab = true          -- Convert tabs into spaces
vim.o.tabstop = 4               -- The width of a tab character
vim.o.shiftwidth = 4            -- Number of spaces used for each step of (auto)indent
vim.o.smartindent = true        -- Make indenting smart (e.g., auto-indenting after an if statement)
vim.o.ignorecase = true

--vim.keymap.set('n', '<leader>b', ':ls<cr>:b<space>')

vim.cmd[[colorscheme onedark]]

vim.opt.grepprg = "rg --vimgrep --glob '!.git' --glob '!tags'"
