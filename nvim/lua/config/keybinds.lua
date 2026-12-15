-- leader is in init.lua

vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { desc = 'Exit terminal mode' })

-- Resize split panes using Shift + Arrow keys
vim.keymap.set('n', '<S-Up>', ':resize +6<CR>', { silent = true })
vim.keymap.set('n', '<S-Down>', ':resize -6<CR>', { silent = true })
vim.keymap.set('n', '<S-Left>', ':vertical resize -2<CR>', { silent = true })
vim.keymap.set('n', '<S-Right>', ':vertical resize +2<CR>', { silent = true })

-- powershell_es.lua
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to Definition' })
vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = 'Show References' })
vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, { desc = 'Go to Implementation' })
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'Rename Variable/Function' })
vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, { desc = 'LSP Code Actions' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show line diagnostic' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show line diagnostic' })

-- telescope
vim.keymap.set("n", "<space><space>", "<cmd>Telescope find_files<cr>", { desc = "Telescope Find Files" })
vim.keymap.set("n", "<leader>b", "<cmd>Telescope buffers<cr>", { desc = "Telescope Buffers" })
--vim.keymap.set("n", "<leader>t", "<cmd>Telescope tags<cr>", { desc = "Telescope Tags" })

vim.keymap.set("n", "<leader>t", "<cmd>ToggleTermCustom<cr>", { desc = "Toggle terminal" })

-- vimwiki
vim.keymap.set("n", "<C-space>", "<cmd>VimwikiToggleListItem<cr>")

vim.keymap.set("n", "-", function()
  local bufname = vim.api.nvim_buf_get_name(0)
  local target = vim.fn.isdirectory(bufname) == 1
      and vim.fn.fnamemodify(bufname, ":p:h:h")
    or vim.fn.expand("%:p:h")

  if target == "" then
    target = vim.fn.getcwd()
  end

  vim.cmd.edit(vim.fn.fnameescape(target))
end, { desc = "Open parent directory with dir.lua" })
