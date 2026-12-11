vim.loader.enable()

-- Plugins
vim.pack.add({
	{ src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
	{ src = 'https://github.com/lewis6991/gitsigns.nvim' },
	{ src = 'https://github.com/MunifTanjim/nui.nvim' },
})

require("plugins.blink")
require("plugins.lsp")
require("plugins.autopairs")
require("plugins.oil")
require("plugins.themery")
require("plugins.noice")
require("plugins.lualine")
require("plugins.fzf")
require("plugins.render-markdown")
require("plugins.toggleterm")
require("plugins.welcome")
