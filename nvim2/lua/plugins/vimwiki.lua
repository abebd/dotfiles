local settings = require("config.settings")

vim.g.vimwiki_list = {
    {
        ext = ".md",
        syntax = "markdown",
    }
}

vim.g.vimwiki_global_ext = 0

local function vimwiki_todo2()
    local search_term = settings.vimwiki_todo_search_string
    local vimwiki_path = settings.vimwiki_diary_path --"H:/docs/diary"

    vim.cmd(string.format("grep --glob '!.git' --glob '!tags' '%s' '%s'", search_term, vimwiki_path))
    vim.cmd('copen')
end

vim.api.nvim_create_user_command("TODO", vimwiki_todo2, {})

