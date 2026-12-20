-- Automatically reload buffers when files are modified externally (e.g., by agy)
vim.opt.autoread = true

local autoread_group = vim.api.nvim_create_augroup("AutoRead", { clear = true })

-- Check for external timestamp changes on focus, buffer switch, idle, or terminal exit
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI", "TermClose", "TermLeave" }, {
  group = autoread_group,
  pattern = "*",
  callback = function()
    if vim.fn.getcmdwintype() == "" and vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
  desc = "Check if any open buffers were modified outside Neovim",
})
