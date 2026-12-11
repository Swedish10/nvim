vim.pack.add({'https://github.com/akinsho/toggleterm.nvim'})

require("toggleterm").setup({
  shell = "nu",
})

-- Toggle the ToggleTerm Terminal
vim.keymap.set('n', '<leader>T', "<cmd>ToggleTerm<cr>")

-- better for exiting terminal mode
vim.keymap.set('t', '<esc>', [[<C-\><C-n>]])
