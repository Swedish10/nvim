local isMinimal = vim.env.NVIM_MINIMAL == "1"

if not isMinimal then
  -- Default plugins
  require("plugins.blink")
  require("plugins.lsp")
  require("plugins.themery")
  require("plugins.noice")
  require("plugins.render-markdown")
  require("plugins.toggleterm")
end
-- isMinimal
require("plugins.autopairs")
require("plugins.oil")
require("plugins.lualine")
require("plugins.fzf")
require("plugins.welcome")
