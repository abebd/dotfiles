require("config.settings")

vim.lsp.config('powershell_es', {
    bundle_path = vim.fn.expand('~/.local/share/powershell-editor-services'),
})
vim.lsp.enable('powershell_es')
