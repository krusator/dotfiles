if vim.fn.has("nvim-0.13") == 0 then
  vim.notify("This config requires Neovim >= 0.13", vim.log.levels.WARN)
end

require('skrug.core')
require('skrug.lazy')
