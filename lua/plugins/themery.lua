vim.pack.add({
	{ src = 'https://github.com/rebelot/kanagawa.nvim' },
	{ src = 'https://github.com/folke/tokyonight.nvim' },
	{ src = 'https://github.com/scottmckendry/cyberdream.nvim' },
	{ src = 'https://github.com/vague-theme/vague.nvim' },
	{ src = 'https://github.com/zaldih/themery.nvim' },
})

require("themery").setup({
  themes = {
    "kanagawa",
    "kanagawa-dragon",
    "kanagawa-wave",
    "kanagawa-lotus",
    "vague",
    "cyberdream",
    "tokyonight",
    "tokyonight-moon",
    "tokyonight-storm",
  }, -- Your list of installed colorschemes.
  livePreview = true, -- Apply theme while picking. Default to true.
})

