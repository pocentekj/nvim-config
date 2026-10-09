-- ===============================
-- Custom commands
-- ===============================

-- Close all buffers except current - use ":BufOnly"
vim.api.nvim_create_user_command("BufOnly", function()
  vim.cmd([[
    %bdelete
    edit #
    bdelete #
  ]])
end, {})

vim.api.nvim_create_user_command('CloseProject', function()
  -- Close all open buffers
  vim.cmd('bufdo bdelete')
  vim.cmd('cd ~')
end, {})

vim.api.nvim_create_user_command('ReloadConfig', function()
  vim.cmd('source ~/.config/nvim/init.lua')
end, {})
