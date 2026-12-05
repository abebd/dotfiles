local settings = require('config.settings')

return {
  "vimwiki/vimwiki",
  init = function()
    vim.g.vimwiki_list = {
      { path = settings.vimwiki_path, 
        syntax = "markdown", 
        ext = ".md" 
    },
    }
  end,

  vim.keymap.set("n", "<leader>x", "<Plug>VimwikiToggleListItem", { 
    desc = "Vimwiki: Toggle Todo Item" 
  })
} 

