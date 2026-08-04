require("oil").setup({
	default_file_explorer = true,
	skip_confirm_for_simple_edits = true,
	delete_to_trash = true,
	columns = {
    "icons",
    -- "permissions",
    -- "size",
    -- "mtime"
  },
	keymaps = {
		["<C-h>"] = false,
		["<C-l>"] = false,
		["<C-c>"] = false,
		["<C-r>"] = "actions.refresh",
		["<M-h>"] = false,
		["q"] = "actions.close",
	},
	view_options = {
		show_hidden = true,
	},
  float = {
    padding = 2,
    max_width = 0.3,
    min_height = 0.2,
    border = "rounded",

  },
})

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory (Oil)" })
vim.keymap.set("n", "<leader>-", "<CMD>Oil --float<CR>", { desc = "Open parent directory in floating window (Oil)" })
