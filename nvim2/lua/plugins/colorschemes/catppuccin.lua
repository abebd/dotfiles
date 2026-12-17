require("catppuccin").setup({
    transparent_background = true,
})

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    local groups = {
      "NormalFloat",
      "TelescopeNormal",
      "TelescopeBorder",
      "TelescopePromptNormal",
      "TelescopePromptBorder",
      "TelescopePromptTitle",
      "TelescopePreviewNormal",
      "TelescopePreviewBorder",
      "TelescopePreviewTitle",
      "TelescopeResultsNormal",
      "TelescopeResultsBorder",
      "TelescopeResultsTitle",
    }
    for _, group in ipairs(groups) do
      vim.api.nvim_set_hl(0, group, { bg = "none" })
    end
  end,
})
