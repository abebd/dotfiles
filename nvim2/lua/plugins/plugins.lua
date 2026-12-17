vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    "https://github.com/vimwiki/vimwiki",
    "https://github.com/tpope/vim-fugitive",
    "https://github.com/tpope/vim-obsession",
    "https://github.com/catppuccin/nvim",
    "https://github.com/rebelot/kanagawa.nvim",
})

require("plugins.telescope")
require("plugins.vimwiki")

--colorschemes
require("plugins.colorschemes.catppuccin")
require("plugins.colorschemes.kanagawa")
