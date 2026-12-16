-- require("blink.cmp").build():pwait()
require("blink.cmp").setup({
  keymap = { preset = 'default' },
  fuzzy = { implementation = 'lua' },
})
