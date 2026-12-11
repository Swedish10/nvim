vim.pack.add({
  {src="https://github.com/saghen/blink.lib"},
  {src="https://github.com/saghen/blink.cmp"}
})

-- require("blink.cmp").build():pwait()

require("blink.cmp").setup({
  keymap = { preset = 'default' },
})
