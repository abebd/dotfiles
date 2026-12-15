return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  event = 'VeryLazy',
  opts = {
    options = {
      theme = 'auto', -- Automatically matches your active colorscheme
      globalstatus = true, -- Single statusline across all splits (Neovim 0.7+)
      component_separators = { left = '│', right = '│' },
      section_separators = { left = '', right = '' }, -- Clean flat look (use ''/'' for powerline arrows)
      disabled_filetypes = {
        statusline = { 'dashboard', 'alpha', 'starter' },
      },
    },
    sections = {
      lualine_a = {
        { 'mode', fmt = function(str) return str:sub(1, 1) end }, -- Shows N, I, V, C instead of full word
      },
      lualine_b = {
        { 'branch', icon = '' },
        {
          'diff',
          symbols = { added = ' ', modified = ' ', removed = ' ' },
        },
        {
          'diagnostics',
          sources = { 'nvim_diagnostic' },
          symbols = { error = ' ', warn = ' ', info = ' ', hint = ' ' },
        },
      },
      lualine_c = {
        {
          'filename',
          path = 1, -- 0 = filename only, 1 = relative path, 2 = absolute path
          symbols = {
            modified = ' ●',
            readonly = ' ',
            unnamed = '[No Name]',
          },
        },
      },
      lualine_x = {
        -- Show active LSP client name(s)
        {
          function()
            local clients = vim.lsp.get_clients({ bufnr = 0 })
            if #clients == 0 then return '' end
            local names = {}
            for _, client in ipairs(clients) do
              table.insert(names, client.name)
            end
            return ' ' .. table.concat(names, ', ')
          end,
        },
        'encoding',
        'fileformat',
        'filetype',
      },
      lualine_y = { 'progress' },
      lualine_z = { 'location' },
    },
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = { { 'filename', path = 1 } },
      lualine_x = { 'location' },
      lualine_y = {},
      lualine_z = {},
    },
  },
}
