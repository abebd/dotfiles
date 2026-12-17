vim.g.mapleader = ","
vim.g.maplocalleader = ","

require("config.keybinds")
require("plugins.plugins")
require("options")
require("terminal")
require("colorscheme")

-- lsp
require("lsp.lua_ls")
