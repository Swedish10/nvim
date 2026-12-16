require("fzf-lua").setup()

vim.keymap.set("n", "<leader>f", ":lua require('fzf-lua').files()<CR>", { desc = "Fuzzy Find Files (cwd)" })
vim.keymap.set("n", "<leader>F", ":lua require('fzf-lua').files({ cwd = '~/' })<CR>", { desc = "Fuzzy Find Files (~/)" })
vim.keymap.set("n", "<leader>fc", ":lua require('fzf-lua').files({ cwd = vim.fn.stdpath('config') })<CR>",
  { desc = "Fuzzy Find Files in Nvim Config" })
vim.keymap.set("n", "<leader>fg", ":lua require('fzf-lua').live_grep()<CR>", { desc = "Live Grep (cwd)" })
vim.keymap.set("n", "<leader>Fg", ":lua require('fzf-lua').live_grep({ cwd = '~/' })<CR>", { desc = "Live Grep (~/)" })
vim.keymap.set("n", "<leader>fk", ":FzeLua keymaps<CR>", { desc = "Fuzzy Search keymaps (cwd)" })
