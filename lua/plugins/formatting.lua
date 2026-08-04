require("conform").setup({
	formatters = {},
	formatters_by_ft = {
		lua = { "stylua" },
		markdown = { "mdformat", "markdown-toc" },
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})
