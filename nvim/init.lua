require("config.lazy")
require("config.keybinds")

require("mason").setup()
require("mason-lspconfig").setup()

require("powershell_es")
require("custom_functions")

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

vim.o.shell = "pwsh"

if vim.fn.has("win32") == 1 then
    vim.o.shell = "pwsh.exe"
    vim.o.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
    vim.o.shellquote = ""
    vim.o.shellxquote = ""
    vim.o.shellpipe = "| Out-File -Encoding UTF8 %s"
    vim.o.shellredir = "| Out-File -Encoding UTF8 %s"
end

vim.cmd[[colorscheme onedark]]

vim.opt.grepprg = "rg --vimgrep --glob '!.git' --glob '!tags'"
