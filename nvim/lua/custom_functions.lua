local settings = require("config.settings")

local function vimwiki_todo2()
    local search_term = settings.vimwiki_todo_search_string
    local vimwiki_path = settings.vimwiki_diary_path --"H:/docs/diary"

    vim.cmd(string.format("grep --glob '!.git' --glob '!tags' '%s' '%s'", search_term, vimwiki_path))
    vim.cmd('copen')
end

vim.api.nvim_create_user_command("TODO", vimwiki_todo2, {})

local function toggle_term()
  -- If current buffer is a terminal, go back
  if vim.bo.buftype == "terminal" then
    vim.cmd("b#")
    return
  end

  -- Look for existing terminal buffer
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf)
      and vim.bo[buf].buftype == "terminal"
    then
      vim.cmd("buffer " .. buf)
      return
    end
  end

  -- No terminal found, create one
  vim.cmd("terminal")
end

vim.api.nvim_create_user_command("ToggleTermCustom", toggle_term, {})

