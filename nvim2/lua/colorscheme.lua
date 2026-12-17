local state_file = vim.fs.joinpath(vim.fn.stdpath("state"), "colorscheme.txt")

local function save_colorscheme(name)
  if not name or name == "" then
    return
  end
  vim.fn.mkdir(vim.fs.dirname(state_file), "p")
  vim.fn.writefile({ name }, state_file)
end

local function load_colorscheme(fallback)
  if vim.fn.filereadable(state_file) == 1 then
    local lines = vim.fn.readfile(state_file)
    local name = vim.trim(lines[1] or "")
    if name ~= "" then
      local ok = pcall(vim.cmd.colorscheme, name)
      if ok then
        return
      end
    end
  end
  if fallback then
    pcall(vim.cmd.colorscheme, fallback)
  end
end

-- Optional helper command if you want a clean wrapper or picker integration
vim.api.nvim_create_user_command("SetColorscheme", function(opts)
  vim.cmd.colorscheme(opts.args)
end, {
  nargs = 1,
  complete = function()
    return vim.fn.getcompletion("", "color")
  end,
})

-- Save whenever the colorscheme changes (via :colorscheme, command, or Lua)
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function(args)
    save_colorscheme(args.match)
  end,
})

load_colorscheme("default")
