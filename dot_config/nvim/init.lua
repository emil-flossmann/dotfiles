vim.cmd.colorscheme("matugen")

-- Live-Reload der matugen-Farben bei SIGUSR1
vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = function()
    local theme = vim.fn.stdpath("config") .. "/lua/matugen-colors.lua"
    if vim.fn.filereadable(theme) == 1 then
      dofile(theme)
    end
  end,
})
