local fterm = require("floaterm").setup({
  border = true,
})

vim.keymap.set("n", "<leader>t", ":FloatermToggle<CR>")
vim.keymap.set("t", "<esc><esc>", "<C-\\><C-n>")
