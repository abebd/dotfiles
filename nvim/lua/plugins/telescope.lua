return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    --keys = {
    --  { "<space><space>", "<cmd>Telescope find_files<cr>", desc = "Telescope Find Files" },
    --  { "<leader>b", "<cmd>Telescope buffers<cr>", desc = "Telecope buffers" },
    --  { "<leader>t", "<cmd>Telescope tags<cr>", desc = "Telecope tags" },
  --},
}
