local host = vim.uv.os_gethostname()

if host == "" then
    vim.o.shell = "pwsh.exe"
    vim.o.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
    vim.o.shellquote = ""
    vim.o.shellxquote = ""
    vim.o.shellpipe = "| Out-File -Encoding UTF8 %s"
    vim.o.shellredir = "| Out-File -Encoding UTF8 %s"

elseif host:match("thunderfury") then
    vim.o.shell = "bash"
end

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

